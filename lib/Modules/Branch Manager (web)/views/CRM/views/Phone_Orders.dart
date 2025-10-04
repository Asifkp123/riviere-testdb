import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Customer Care (Web)/modalClass/modals.dart';
import '../../../Providers/branch_manager_provider.dart';
import '../branchManagerPagination.dart';

class PhoneOrders extends StatelessWidget {
  PhoneOrders({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(16),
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
                    text: 'Phone Orders',
                    fontSize: font18,
                    fontweight: wt500,
                    color: black0000,
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                          child: InkWell(
                            onTap: () {
                              value.fromDatePhoneOrderGM(context);
                            },
                            child: Container(
                              height: 50,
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
                                  Icon(Icons.calendar_month,
                                      color: grey5454, size: 20.6),
                                  SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedPhOrdFromDateGM != null
                                        ? "${value.selectedPhOrdFromDateGM!.day} - ${value.selectedPhOrdFromDateGM!.month} - ${value.selectedPhOrdFromDateGM!.year}"
                                        : "From date",
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              value.toDatePhOrdGM(context);
                            },
                            child: Container(
                              height: 50,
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
                                  Icon(Icons.calendar_month,
                                      color: grey5454, size: 20.6),
                                  SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedPhOrdToDateGM != null
                                        ? "${value.selectedPhOrdToDateGM!.day} - ${value.selectedPhOrdToDateGM!.month} - ${value.selectedPhOrdToDateGM!.year}"
                                        : "To date",
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              if (value.selectedPhoneOrderMonthDateGM != null) {
                                // Get weeks for the selected month
                                List<String> weeks =
                                    value.calculatePhoneOrderWeeks(
                                        value.selectedPhoneOrderMonthDateGM!);

                                // Display the weeks in a dialog
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text(
                                        "Weeks in ${DateFormat.MMMM().format(value.selectedPhoneOrderMonthDateGM!)}"),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: weeks.map((week) {
                                        return ListTile(
                                          title: Text(week),
                                          onTap: () {
                                            // Set the selected week when a week is tapped
                                            value.setSelectedPhoneOrderWeek(
                                                week);

                                            // Close the dialog after selecting a week
                                            Navigator.pop(context);
                                          },
                                        );
                                      }).toList(),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: Text("Close"),
                                      ),
                                    ],
                                  ),
                                );
                              } else {
                                // Show a message if no month is selected
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text("Please select a month first!"),
                                      backgroundColor: Colors.red),
                                );
                              }
                            },
                            child: Container(
                              height: 50,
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
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.calendar_month,
                                      color: grey5454, size: 20.6),
                                  SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedPhoneOrderWeek != null
                                        ? value.selectedPhoneOrderWeek!
                                        : "Select week", // Display the selected week
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              value.phoneOrderMonthPicker(context);
                            },
                            child: Container(
                              height: 50,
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
                                  Icon(Icons.calendar_month,
                                      color: grey5454, size: 20.6),
                                  SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedPhoneOrderMonthDateGM !=
                                            null
                                        ? "${DateFormat.MMMM().format(value.selectedPhoneOrderMonthDateGM!)} ${value.selectedPhoneOrderMonthDateGM!.year}"
                                        : "Month date",
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      // sizedBoxWT12,
                      // Expanded(
                      //     child: Container(
                      //   height: 41,
                      //   decoration: BoxDecoration(
                      //     color: whiteFFFF,
                      //     borderRadius: BorderRadius.circular(25),
                      //     border: Border.all(color: grey9B9B),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         color: grey9B9B.withOpacity(0.3),
                      //         spreadRadius: 0,
                      //         blurRadius: 1,
                      //         offset: const Offset(
                      //             1, 3), // Changes position of shadow
                      //       ),
                      //     ],
                      //   ),
                      //   child: DropDownButton_Widget(
                      //     height: 35,
                      //     items: [
                      //       'Dubai',
                      //       'Ajman',
                      //       'Sharjah',
                      //       'Abu Dhabi',
                      //       'Al Ain'
                      //     ],
                      //     label: 'Select Region',
                      //     textColor: black0000,
                      //   ),
                      // )),
                      sizedBoxWT12,
                      Expanded(
                          child: DropDownButton_Widget(
                        height: 50,
                        borderRadius: 25,
                        borderColor: grey9B9B,
                        items: [
                          '102',
                          '104',
                          '106',
                          '206',
                        ],
                        label: 'Select Route',
                        textColor: black0000,
                      )),
                      sizedBoxWT12,
                      Expanded(
                          child: DropDownButton_Widget(
                        height: 50,
                        borderRadius: 25,
                        borderColor: grey9B9B,
                        items: [
                          '5 Gallon Bottles',
                          'Dispenser',
                          'C',
                          'D',
                        ],
                        label: 'Select Product',
                        textColor: black0000,
                      )),
                      sizedBoxWT12,
                      Expanded(
                        child: Container(
                          height: 50,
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
                        radius: 25,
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
                                height: 50,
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              width: 208,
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
                                      text: 'Total  Orders',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: '${value.totalBranchPhoneOrders}',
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
                              width: 208,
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
                                      text: 'Delivered Orders ',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text:  '${value.phoneOrdersBranchDeliveredCount}',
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
                              width: 208,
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
                                      text: 'Pending Orders',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text:  '${value.phoneOrdersBranchPendingCount}',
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
                              width: 208,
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
                                      text: 'Cancelled Orders',
                                      fontSize: 10,
                                      color: grey5454,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                    Text_Widget(
                                      text: "${value.phoneOrdersBranchCancelledCount}",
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
                      );
                    }
                  ),


                  // Pagination
                  Container(
                      height: height*0.5,width: width*0.8,
                      child:
                      _buildDataTable( context)
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: BranchManagerPaginationWidget(callType: "PHONEORDER"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Flexible(
      fit: FlexFit.tight,
      child: Container(
        height: height / 1.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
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
                            " SL.No",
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
                          width: width / 9,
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
                          width: width / 7,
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
                          width: width / 10,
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
                          width: width / 9,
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
                          width: width / 9.5,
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
                          width: width / 6,
                          child: Text(
                            "Products",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 120,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 6,
                          child: Text(
                            "Quantity",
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
                            "Payment Type",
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
                            "Urgent Order",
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
                            "Date Of Order",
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
                            "Time Of Order",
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
                            "Customer Message",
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
                          width: width / 10,
                          child: Text(
                            "Date Of Delivery",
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
                            "Remarks",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 120,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 9,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Delivery Status",
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: width / 120,
                                ),
                              ),
                              SizedBox(width: 8),
                              Image.asset(
                                "assets/images/sort icon.png",
                                scale: height / 125,
                              ),
                            ],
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
                        builder: (context, tValue, _) {

                          if (tValue.isLoadingBranchFetchActivity) {
                            return SizedBox(
                              height: height / 2,
                              width: width,
                              child: const Center(
                                child: CircularProgressIndicator(color: Colors.blue),
                              ),
                            );
                          }

                          if (tValue.filterBranchActivityList.isEmpty) {
                            return SizedBox(
                              height: height / 2,
                              width: width,
                              child: Center(
                                child: Text(
                                  "No records found",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 80,
                                  ),
                                ),
                              ),
                            );
                          }
                          return Table(
                            columnWidths: {
                              0: FixedColumnWidth(width / 19), // SL.No
                              1: FixedColumnWidth(width / 8), // Region
                              2: FixedColumnWidth(width / 9), // Route
                              3: FixedColumnWidth(width / 9), // Agent Name
                              4: FixedColumnWidth(width / 7), // Customer type
                              5: FixedColumnWidth(width / 10), // Customer Name
                              6: FixedColumnWidth(width / 9), // Customer ID
                              7: FixedColumnWidth(width / 9), // Mobile Number
                              8: FixedColumnWidth(width / 9.5), // Service Day
                              9: FixedColumnWidth(width / 9.5), // DSR Bottles
                              10: FixedColumnWidth(width / 9), // Building Name
                              11: FixedColumnWidth(width / 8), // Floor Number
                              12: FixedColumnWidth(width / 9), // Room Number
                              13: FixedColumnWidth(width / 6), // Products
                              14: FixedColumnWidth(width / 6), // Quantity
                              15: FixedColumnWidth(width / 10), // Payment Type
                              16: FixedColumnWidth(width / 10), // Urgent Order
                              17: FixedColumnWidth(width / 10), // Date Of Order
                              18: FixedColumnWidth(width / 10), // Time Of Order
                              19: FixedColumnWidth(width / 10), // Customer Message
                              20: FixedColumnWidth(width / 10), // Assigned To
                              21: FixedColumnWidth(width / 10), // Date Of Delivery
                              22: FixedColumnWidth(width / 9), // Remark
                              23: FixedColumnWidth(width / 9), // Delivery Status
                            },
                            children: List.generate(tValue.filterBranchActivityList.length, (index) {
                              var activity = tValue.filterBranchActivityList[index];
                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                              // Collect all products with non-zero quantities
                              List<Map<String, dynamic>> productsList = [];

                              // Accessories
                              for (var product in val.accessoriesBranchListNew) {
                                var matchedProduct = activity.productModel.firstWhere(
                                      (p) => p.productID == product.productId,
                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                );
                                if (matchedProduct.quantity > 0) {
                                  productsList.add({
                                    'name': product.productName,
                                    'quantity': matchedProduct.quantity.toString(),
                                  });
                                }
                              }

                              // Pet Bottles
                              for (var product in val.petBottlesListNew) {
                                var matchedProduct = activity.productModel.firstWhere(
                                      (p) => p.productID == product.productId,
                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                );
                                if (matchedProduct.quantity > 0) {
                                  productsList.add({
                                    'name': product.productName,
                                    'quantity': matchedProduct.quantity.toString(),
                                  });
                                }
                              }

                              // Five Gallon
                              for (var product in val.fiveGallonListNew) {
                                var matchedProduct = activity.productModel.firstWhere(
                                      (p) => p.productID == product.productId,
                                  orElse: () => SelectedProduct(productID: '', productName: '', productCategory: '', price: '', quantity: 0),
                                );
                                if (matchedProduct.quantity > 0) {
                                  productsList.add({
                                    'name': product.productName,
                                    'quantity': matchedProduct.quantity.toString(),
                                  });
                                }
                              }

                              // Coupense
                              for (var product in val.couponsListNewForPhoneOrder) {
                                var matchedProduct = activity.productModel.firstWhere(
                                      (p) => p.productID == product.couponId,
                                  orElse: () => SelectedProduct(
                                    productID: '',
                                    productName: '',
                                    productCategory: '',
                                    price: '',
                                    quantity: 0,
                                  ),
                                );
                                if (matchedProduct.quantity > 0) {
                                  productsList.add({
                                    'name': product.name,
                                    'quantity': matchedProduct.quantity.toString(),
                                  });
                                }
                              }


                              return TableRow(
                                decoration: BoxDecoration(color: colorRow),
                                children: [
                                  tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                  tableCellText(activity.customerRegion, width, height),
                                  tableCellText(activity.customerRoute, width, height),
                                  tableCellText(activity.agentName, width, height),
                                  tableCellText(activity.customerCategory, width, height),
                                  tableCellText(activity.customerName, width, height),
                                  tableCellText(activity.customerId, width, height),
                                  tableCellText("${activity.customerPhoneNumber[0]}", width, height),
                                  tableCellText(activity.deliveryDay, width, height),
                                  tableCellText(activity.dsrBottles, width, height),
                                  tableCellText(activity.customerBuildingName, width, height),
                                  tableCellText(activity.customerFloorNo, width, height),
                                  tableCellText(activity.customerRoomNo, width, height),
                                  // Products Column with Vertical List
                                  TableCell(
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      height: productsList.isNotEmpty ? null : height / 15, // Dynamic height for multiple products
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      child: productsList.isNotEmpty
                                          ? Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: productsList.map((product) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(vertical: 2),
                                            child: Text(
                                              product['name'],
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontSize: width / 140,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          );
                                        }).toList(),
                                      )
                                          : Text(
                                        "No Products",
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w400,
                                          fontSize: width / 140,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Quantity Column with Vertical List
                                  TableCell(
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      height: productsList.isNotEmpty ? null : height / 15, // Dynamic height for multiple quantities
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      child: productsList.isNotEmpty
                                          ? Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: productsList.map((product) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(vertical: 2),
                                            child: Text(
                                              product['quantity'],
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontSize: width / 140,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          );
                                        }).toList(),
                                      )
                                          : Text(
                                        "—",
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w400,
                                          fontSize: width / 140,
                                        ),
                                      ),
                                    ),
                                  ),
                                  tableCellText(activity.paymentType, width, height),
                                  tableCellText(activity.urgentOrder ? "Yes" : "No", width, height),
                                  tableCellText(activity.date, width, height),
                                  tableCellText(activity.time, width, height),
                                  tableCellTextToolTip(activity.customerMessage, width, height),
                                  tableCellText(activity.assignedTo, width, height),
                                  tableCellText(
                                        () {
                                      if (activity.phoneOrderDeliveryDate == null || activity.phoneOrderDeliveryDate.isEmpty || activity.phoneOrderDeliveryDate == '-') {
                                        return "N/A";
                                      }
                                      try {
                                        final parsedDate = DateTime.parse(activity.phoneOrderDeliveryDate);
                                        return DateFormat('dd-MM-yyyy').format(parsedDate);
                                      } catch (e) {
                                        print('Error parsing date: ${activity.phoneOrderDeliveryDate}, Error: $e');
                                        return "Invalid Date";
                                      }
                                    }(),
                                    width,
                                    height,
                                  ),
                                  tableCellTextToolTip(activity.remarks, width, height),
                                  TableCell(
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      height: height / 15,
                                      child: Container(
                                        width: width / 18,
                                        height: height / 26,
                                        decoration: BoxDecoration(
                                          color: activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "completed" ? Color(0XFFB4FFC7) :
                                          activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "pending" ? Color(0XFFFFC471) :
                                          activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "cancelled" ? Color(0XFFFFCBC8):
                                          activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "delivered" ?   Color(0XFFB4FFC7) :
                                          activity.phoneOrderDeliveryStatus.trim().toLowerCase() == "rescheduled" ? Color(0xffFFAFDDF3) :
                                          Color(0xffC3ECFF),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Center(
                                          child: Text_Widget(
                                            text: activity.phoneOrderDeliveryStatus,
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
Widget tableCellTextToolTip(String text, double width, double height, {double? customHeight}) {
  return TableCell(
    child: Container(
      alignment: Alignment.centerLeft,
      height: customHeight ?? height / 15,
      child: Tooltip(
        message: text.isEmpty ? "" : text,
        preferBelow: false,
        verticalOffset: -32,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: width / 135,
          ),
        ),
      ),
    ),
  );
}
