import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'branchManagerPagination.dart';

class NewCustomerScreencrmBm extends StatelessWidget {
  NewCustomerScreencrmBm({super.key});


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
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
                    text: 'New Customers',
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
                        return
                          Expanded(
                          child: Container(
                            height: 40,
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
                                      value.selectedNewEnquiryDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedEnquiryDate2 != null
                                      ? "${value.selectedEnquiryDate2!.day} - ${value.selectedEnquiryDate2!.month} - ${value.selectedEnquiryDate2!.year}"
                                      : "Enquiry Date",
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
                            height: 40,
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
                                      value.selectedNewFollowUpDate(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedFollowUpDate2 != null
                                      ? "${value.selectedFollowUpDate2!.day} - ${value.selectedFollowUpDate2!.month} - ${value.selectedFollowUpDate2!.year}"
                                      : "Follow Up Date",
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
                        height: 40,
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
                        height: 40,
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
                            'Active',
                            'Not Active',
                            'Pending',
                          ],
                          label: 'Status',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                        child: Container(
                          width: 154,
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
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
                                height: 40,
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
                  Consumer<BranchManagerProvider>(
                    builder: (context,value,child) {
                      return Row(
                        children: [
                          Expanded(
                            child: Container(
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
                                      text: 'Total Enquiries',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.totalBracnhWiseNewCustomer}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT16,
                          Expanded(
                            child: Container(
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
                                      text: 'Active ',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.newCustomerBranchActiveCount}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT16,
                          Expanded(
                            child: Container(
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
                                      text: "${value.newCustomerBranchPendingCount}",
                                      textOverflow: TextOverflow.ellipsis,
                                      fontSize: font16,
                                      color: blue3F9D,
                                      fontweight: wt700,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT16,
                          // Expanded(
                          //   child: Container(
                          //     padding:
                          //         EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          //     decoration: BoxDecoration(
                          //         color: blueDAEE,
                          //         borderRadius: BorderRadius.circular(8)),
                          //     child: Flexible(
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Text_Widget(
                          //             text: 'Not Active',
                          //             fontSize: 10,
                          //             color: grey5454,
                          //             textOverflow: TextOverflow.ellipsis,
                          //           ),
                          //           Text_Widget(
                          //             text: "10",
                          //             textOverflow: TextOverflow.ellipsis,
                          //             fontSize: font16,
                          //             color: blue3F9D,
                          //             fontweight: wt700,
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // sizedBoxWT16,
                          ElevatedButton(
                            onPressed: () {
                              value.generateTicketExcel(value.filterBranchActivityList,'NEW_CUSTOMER');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue3F9D,
                              fixedSize: Size(200, 57),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/web/icons/downloadicon.png',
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
                      );
                    }
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: _buildDataTable(context),
                  ),
                  // Pagination
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: BranchManagerPaginationWidget(callType: "NEW CUSTOMER"),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return
      Flexible(
      fit: FlexFit.tight,
      child: Container(
        height: height / 1.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Flexible(
          fit: FlexFit.tight,
          child: Consumer<BranchManagerProvider>(
            builder: (context, val, child) {
              print(val.filterBranchActivityList.length.toString()+' LFRKNRFRFRJLFN ');
              print(val.activityBranchList.length.toString()+' FNRKJFNRF ');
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
                        mainAxisAlignment:
                        MainAxisAlignment.start,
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
                              "Agent",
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
                              "Region",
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
                              "Route",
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
                              "Customer Name",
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
                              "Customer ID",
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
                            width: width / 9.5,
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
                              "Address",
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
                              "Building Name",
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
                              "Floor Number",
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
                              "Room Number",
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
                              "Date Of Enquiry",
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
                              "Follow Up Date",
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: width / 120,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: width / 8.5,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.start,
                              children: [
                                Text(
                                  "5 Gallon Water",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Image.asset(
                                    "assets/web/images/sort icon.png",
                                    scale: height / 125),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 9,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Mini Dispenser",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Image.asset(
                                    "assets/web/images/sort icon.png",
                                    scale: height / 125),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 10,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Assigned to",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Image.asset(
                                    "assets/web/images/sort icon.png",
                                    scale: height / 125),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 10,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Customer Status",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 120,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Image.asset(
                                    "assets/web/images/sort icon.png",
                                    scale: height / 125),
                              ],
                            ),
                          ),
                          // SizedBox(
                          //   width: width / 10,
                          //   child: Text(
                          //     "Call",
                          //     style: GoogleFonts.poppins(
                          //       color: Colors.black,
                          //       fontWeight: FontWeight.w500,
                          //       fontSize: width / 120,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    Flexible(
                      fit: FlexFit.tight,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child:
                        Consumer<BranchManagerProvider>(
                          builder: (context, tVal, _) {
                            if (tVal.isLoadingBranchFetchActivity) {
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
                            else if (tVal.activityBranchList.isEmpty) {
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
                                  19: FixedColumnWidth(width / 10),
                                },
                                children: List.generate(
                                    tVal.filterBranchActivityList.length,
                                        (index) {
                                      var activity =
                                      tVal.filterBranchActivityList[index];
                                      Color colorRow = index.isEven
                                          ? Colors.white
                                          : whiteF4F4;
                                      return TableRow(
                                        decoration: BoxDecoration(
                                          color: colorRow,
                                        ),
                                        children: [
                                          tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),

                                          tableCellText(
                                              activity.agentName,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerRegion,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerRoute,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerName,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerId,
                                              width,
                                              height),
                                          // tableCellText(
                                          //     "+ ${activity.customerPhoneNumber}",
                                          //     width,
                                          //     height),
                                          tableCellText("${activity.customerPhoneNumber[0]}", width, height),

                                          tableCellText(
                                              activity.deliveryDay.join(','),
                                              width,
                                              height),
                                          tableCellText(
                                              activity.dsrBottles,
                                              width,
                                              height),
                                          tableCellText(
                                              "${activity.streetName},${activity.mainRoad},${activity.landMark}",
                                              width,
                                              height),
                                          tableCellText(
                                              activity
                                                  .customerBuildingName,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerFloorNo,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.customerRoomNo,
                                              width,
                                              height),
                                          tableCellText(activity.date,
                                              width, height),
                                          tableCellText(
                                              activity.deliveryDate,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.fiveGallon,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.minidispenser,
                                              width,
                                              height),
                                          tableCellText(
                                              activity.assignedTo,
                                              width,
                                              height),
                                          TableCell(
                                            child: Container(
                                              alignment:
                                              Alignment.centerLeft,
                                              height: height / 15,
                                              child: Container(
                                                width: width / 18,
                                                height: height / 26,
                                                decoration:
                                                BoxDecoration(
                                                  color: activity
                                                      .customerStatus
                                                      .toLowerCase() ==
                                                      "active"
                                                      ? webFC7
                                                      : webBC8,
                                                  borderRadius:
                                                  BorderRadius
                                                      .circular(12),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: activity
                                                        .customerStatus,
                                                    fontSize:
                                                    width / 135,
                                                    color: Colors.black,
                                                    fontweight:
                                                    FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          // TableCell(
                                          //   child: Container(
                                          //     alignment: Alignment.centerLeft,
                                          //     height: height / 15,
                                          //     child: Container(
                                          //       width: width / 18,
                                          //       height: height / 26,
                                          //       decoration:
                                          //       BoxDecoration(
                                          //         color:
                                          //         Colors.blueAccent,
                                          //         borderRadius:
                                          //         BorderRadius
                                          //             .circular(8),
                                          //       ),
                                          //       child: Center(
                                          //         child: Text_Widget(
                                          //           text: "Call",
                                          //           fontSize:
                                          //           width / 135,
                                          //           color: Colors.white,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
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
Widget tableCellText(String text, double width, double height,
    {double? customHeight}) {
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
