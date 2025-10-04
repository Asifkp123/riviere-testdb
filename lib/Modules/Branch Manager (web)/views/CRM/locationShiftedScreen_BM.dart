import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'branchManagerPagination.dart';

class LocationShiftedScreenBm extends StatelessWidget {
  LocationShiftedScreenBm({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousScreen();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyF4F5),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: whiteEBEB.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  1, 1), // Changes position of shadow
                            ),
                          ]),
                      child: Icon(
                        CupertinoIcons.back,
                        size: 25,
                        color: black0000,
                      ),
                    ),
                  ),
                  sizedBoxWT25,
                  Text_Widget(
                    text: 'Location Shifted ',
                    fontSize: font18,
                    fontweight: wt500,
                    color: black0000,
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectedLocFromDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedFromDateNew != null
                                      ? "${value.selectedFromDateNew!.day} - ${value.selectedFromDateNew!.month} - ${value.selectedFromDateNew!.year}"
                                      : "From date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectedLocToDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedToDateNew != null
                                      ? "${value.selectedToDateNew!.day} - ${value.selectedToDateNew!.month} - ${value.selectedToDateNew!.year}"
                                      : "To date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectLocWeekFromDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedStartDate != null &&
                                          value.selectedEndDate != null
                                      ? "${value.selectedStartDate!.day} - ${value.selectedStartDate!.month} - ${value.selectedStartDate!.year}  to  ${value.selectedEndDate!.day} - ${value.selectedEndDate!.month} - ${value.selectedEndDate!.year}"
                                      : "Week date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectedLocMonthDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedMonthDateNew != null
                                      ? "${value.getMonthStartDate().day} - ${value.getMonthStartDate().month} - ${value.getMonthStartDate().year}  to   ${value.getMonthEndDate().day} - ${value.getMonthEndDate().month} - ${value.getMonthEndDate().year}"
                                      : "Month date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: grey9B9B.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 1,
                                offset: const Offset(
                                    1, 3), // Changes position of shadow
                              ),
                            ]),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            'Dubai',
                            'Abu Dhabi',
                            'Sharjah',
                            'Al ain',
                            'Ajman'
                          ],
                          label: 'Select Region',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: grey9B9B.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 1,
                                offset: const Offset(
                                    1, 3), // Changes position of shadow
                              ),
                            ]),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            '102',
                            '104',
                            '106',
                            '206',
                          ],
                          label: 'Select Route',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                        child: Container(
                          width: 154,
                          padding: EdgeInsets.symmetric(
                            vertical: 9.5,
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: blue3F9D, // Background color
                            borderRadius:
                                BorderRadius.circular(28), // Rounded corners
                            boxShadow: [
                              BoxShadow(
                                color: greyDADA,
                                blurRadius: 1,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Image(
                              //   image: AssetImage('assets/icons/locationNew.png'),
                              //   width: 16,
                              //   color:isSelected? whiteFFFF:grey5454,
                              // ),

                              // Image.asset('assets/icons/locationNew.png',scale: 1, ),
                              Icon(Icons.search_outlined,
                                  color: whiteFFFF), // Location icon
                              SizedBox(width: 8),
                              Text_Widget(
                                text: 'Search',
                                fontSize: font14,
                                color: whiteFFFF,
                              )
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT12,
                      CircleAvatar(
                        backgroundColor: blue3F9D,
                        radius: 22,
                        child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.restart,
                              color: whiteFFFF,
                            )),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Row(
                      children: [
                        Expanded(
                          child: Consumer<BranchManagerProvider>(
                              builder: (context,value,child) {
                              return Container(
                                height: 37.8,
                                decoration: BoxDecoration(
                                    color: transparent,
                                    borderRadius: BorderRadius.circular(25),
                                    boxShadow: [
                                      BoxShadow(
                                        color: grey9B9B.withOpacity(0.3),
                                        spreadRadius: 0,
                                        blurRadius: 1,
                                        offset: const Offset(
                                            1, 3), // Changes position of shadow
                                      ),
                                    ]),
                                child: SearchBar_Widget(
                                  onChanged: (data){
                                    value.searchBranchActivities(data);
                                  },
                                  borderColor: grey9B9B,
                                  borderRadius: 25,
                                  label: 'Search Customer Name , Id',
                                  length: 524,
                                ),
                              );
                            }
                          ),
                        ),
                        Expanded(child: sizedBoxWT10)
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Consumer<BranchManagerProvider>(
                          builder: (context,value,child) {
                            return Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                  color: blueDAEE,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: 'Total',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.locationShiftedBranchTotalCount}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                      sizedBoxWT16,
                      Expanded(
                        child: Consumer<BranchManagerProvider>(
                          builder: (context,value,child) {
                            return Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                  color: blueDAEE,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: 'Verified',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.locationShiftedBranchVerifiedCount}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                      sizedBoxWT16,
                      Expanded(
                        child: Consumer<BranchManagerProvider>(
                            builder: (context,value,child) {
                            return Container(
                              padding:
                                  EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                  color: blueDAEE,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: 'Pending',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.locationShiftedBranchPendingCount}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                      sizedBoxWT16,
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          fixedSize: Size(200, 57),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/downloadicon.png',
                              width: 24.0,
                              height: 24.0,
                            ),
                            sizedBoxWT8,
                            Text_Widget(
                              text: 'Download',
                              fontSize: font16,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 15,),
                  Container(
                      height: height*0.5,width: width*0.8,
                      child: _buildDataTable( context)),
                  SizedBox(height: 10,),
                  // Pagination
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return               Flexible(
      fit: FlexFit.tight,
      child: Container(
        height: height / 1.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: Consumer<BranchManagerProvider>(
                builder: (context, val, child) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: tableblue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 54,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: width / 19,
                                child: Text(
                                  "  SL.No",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 8,
                                child: Text(
                                  "Agent Name",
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
                                  "Customer type",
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
                                  "Customer Name",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 7,
                                child: Text(
                                  "Customer ID",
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
                                  "Mobile Number",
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
                                  "Service Day",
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
                                  "DSR Bottles",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9.5,
                                child: Text(
                                  "Previous Region",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 9.5,
                                child: Text(
                                  "Previous Route",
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
                                  "Previous Building",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 8,
                                child: Text(
                                  "Previous Floor",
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
                                  "Previous Room",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 7,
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
                                width: width / 9,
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
                                width: width / 8.5,
                                child: Text(
                                  "Shifted Region",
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
                                  "Shifted Route",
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
                                  "Address",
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
                                  "Location",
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
                                  "Shifted Building",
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
                                  "Shifted Floor",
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
                                  "Shifted Room",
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
                                  "Assigned To",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 7,
                                child: Text(
                                  "Customer Message",
                                  style: GoogleFonts.poppins(
                                    color:Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width/ 120,
                                  ),
                                ),
                              ),
                              // SizedBox(
                              //   width: width / 9,
                              //   child: Text(
                              //     "Edit",
                              //     style: GoogleFonts.poppins(
                              //       color: Colors.black,
                              //       fontWeight: FontWeight.w500,
                              //       fontSize: width / 120,
                              //     ),
                              //   ),
                              // ),
                              SizedBox(
                                width: width / 9,
                                child: Text(
                                  "Status",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.tight,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Consumer<BranchManagerProvider>(
                              builder: (context, tval, _) {
                                if (tval.isLoadingBranchFetchActivity) {
                                  return Container(
                                    height: height / 2,
                                    width: width,
                                    alignment: Alignment.center,
                                    child: const Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Center(
                                          child: CircularProgressIndicator(color: Colors.blue,),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                else if (tval.filterBranchActivityList.isEmpty) {
                                  return Container(
                                    height: height / 2,
                                    width: width,
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "No records found",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width / 80,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  return Table(
                                    columnWidths: {
                                      0: FixedColumnWidth(width / 19),
                                      1: FixedColumnWidth(width / 8),
                                      2: FixedColumnWidth(width / 9),
                                      3: FixedColumnWidth(width / 9),
                                      4: FixedColumnWidth(width / 7),
                                      5: FixedColumnWidth(width / 10),
                                      6: FixedColumnWidth(width / 9),
                                      7: FixedColumnWidth(width / 9),
                                      8: FixedColumnWidth(width / 9.5),
                                      9: FixedColumnWidth(width / 9.5),
                                      10: FixedColumnWidth(width / 9),
                                      11: FixedColumnWidth(width / 8),
                                      12: FixedColumnWidth(width / 9),
                                      13: FixedColumnWidth(width / 7),
                                      14: FixedColumnWidth(width / 9),
                                      15: FixedColumnWidth(width / 8.5),
                                      16: FixedColumnWidth(width / 9),
                                      17: FixedColumnWidth(width / 10),
                                      18: FixedColumnWidth(width / 10),
                                      19: FixedColumnWidth(width / 9),
                                      20: FixedColumnWidth(width / 9),
                                      21: FixedColumnWidth(width / 9),
                                      22: FixedColumnWidth(width / 9),
                                      23: FixedColumnWidth(width / 10),
                                      24: FixedColumnWidth(width / 9),
                                      25: FixedColumnWidth(width / 9),
                                    },
                                    children: List.generate(tval.filterBranchActivityList.length, (index) {
                                      var activity = tval.filterBranchActivityList[index];
                                      Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                      return TableRow(
                                        decoration: BoxDecoration(
                                          color: colorRow,
                                        ),
                                        children: [
                                          tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                          tableCellText(activity.agentName, width, height),
                                          tableCellText(activity.customerCategory, width, height),
                                          tableCellText(activity.customerName, width, height),
                                          tableCellText(activity.customerId, width, height),
                                          tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                          tableCellText(activity.deliveryDay, width, height),
                                          tableCellText(activity.dsrBottles, width, height),
                                          // tableCellText(activity.dsrBottles, width, height),
                                          tableCellText(activity.customerRegion, width, height),
                                          tableCellText(activity.customerRoute, width, height),
                                          tableCellText(activity.customerBuildingName, width, height),
                                          tableCellText(activity.customerFloorNo, width, height),
                                          tableCellText(activity.customerRoomNo, width, height),
                                          tableCellText(activity.shiftedDate, width, height),
                                          tableCellText(activity.time, width, height),
                                          tableCellText(activity.shiftedRegion, width, height),
                                          tableCellText(activity.shiftedRoute, width, height),
                                          tableCellTextBlue(
                                            "${activity.shiftedStreet}, ${activity.shiftedLandmark}",
                                            width,
                                            height,
                                            onTap: () async {
                                              final lat = activity.shiftedLocLat;
                                              final lng = activity.shiftedLocLong;
                                              final googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
                                              if (await canLaunch(googleMapsUrl)) {
                                                await launch(googleMapsUrl);
                                              } else {
                                                print('Could not launch Google Maps');
                                              }
                                            },
                                          ),
                                          tableCellText(activity.shiftedLandmark, width, height),
                                          tableCellText(activity.shiftedBuildingName, width, height),
                                          tableCellText(activity.shiftedFloor, width, height),
                                          tableCellText(activity.shiftedRoomNo, width, height),
                                          tableCellText(activity.assignedTo, width, height),
                                          tableCellText(activity.customerMessage, width, height),

                                          // TableCell(
                                          //   child: InkWell(
                                          //     onTap: () async {
                                          //
                                          //       val.updateShiftLocation(activity);
                                          //
                                          //       val.isEditing = true;
                                          //       val.fetchShiftLocationJobRoles();
                                          //       // var customers = await value100.fetchCustomerDetails(activity.customerMainPhoneNumber);
                                          //       // if (customers != null && value100.customerDetails != null) {
                                          //       //   String? region = customers.first['REGION']; // Use first customer's region
                                          //       //   String? cusID = customers.first['CUSTOMER_ID'];
                                          //       showDialog(
                                          //         context: context,
                                          //         builder: (BuildContext context) {
                                          //           return ShiftCustomer_showDialogue(
                                          //             cusID: activity.customerId,
                                          //             docId: activity.id,
                                          //             isEditing: true,
                                          //             region: activity.customerRegion!, routeId: activity.assignedRoute,
                                          //
                                          //
                                          //           );
                                          //         },
                                          //       );
                                          //
                                          //     },
                                          //     child: Container(
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 15,
                                          //       child: Container(
                                          //         width: width / 18,
                                          //         height: height / 26,
                                          //         decoration: BoxDecoration(
                                          //           color: Colors.blueAccent,
                                          //           borderRadius: BorderRadius.circular(8),
                                          //         ),
                                          //         child: Center(
                                          //           child: Text_Widget(
                                          //             text: "Edit",
                                          //             fontSize: width / 135,
                                          //             color: Colors.white,
                                          //           ),
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Container(
                                                width: width / 18,
                                                height: height / 26,
                                                decoration: BoxDecoration(
                                                  color: activity.shiftedStatus.trim().toLowerCase() == "pending" ? webBC8 : webFC7,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: activity.shiftedStatus,
                                                    fontSize: width / 135,
                                                    color: Colors.black,
                                                    fontweight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                  );
                                }


                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: BranchManagerPaginationWidget(callType: "SHIFT_LOCATION"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
Widget tableCellText(String text, double width, double height, {double? customHeight}) {
  return TableCell(
    child: Container(
      alignment: Alignment.centerLeft,
      height: customHeight ?? height / 15,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: width / 135,
        ),
      ),
    ),
  );
}
Widget tableCellTextBlue(String text, double width, double height, {double? customHeight, VoidCallback? onTap}) {
  return TableCell(
    child: InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.blue,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    ),
  );
}
