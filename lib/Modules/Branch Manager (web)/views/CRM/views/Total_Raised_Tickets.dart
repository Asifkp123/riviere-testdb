import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/widgets/buildDownloadButton.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/widgets/buildInfoCard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Branch Controller/crmProvider.dart';
import '../../../Providers/branch_manager_provider.dart';
import '../branchManagerPagination.dart';

class TotalRaisedTickets extends StatelessWidget {
  TotalRaisedTickets({super.key});
  final ValueNotifier<String?> selectedRouteNotifier = ValueNotifier<String?>(null);
  final ValueNotifier<String?> selectedStatus = ValueNotifier<String?>('Select Status');
  final ScrollController verticalScrollCT = ScrollController();
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  Widget _buildDataTable(BuildContext context) {
    BranchManagerProvider bmProvider = Provider.of<BranchManagerProvider>(
        context, listen: false);
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    // Filter out the "Total" row from the rows data permanently
    return               Flexible(
      fit: FlexFit.tight,
      child: Container(
        height: height / 1.2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: SingleChildScrollView(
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
                        "DSR",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width / 9.5,
                      child: Row(
                        children: [
                          Text(
                            "5 Gallon Bottle",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 120,
                            ),
                          ),
                          SizedBox(width: 8),
                          Image.asset("assets/images/sort icon.png", scale: height / 125),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: width / 9,
                      child: Row(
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
                          Image.asset("assets/images/sort icon.png", scale: height / 125),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: width / 8,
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
                      width: width / 7,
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
                      width: width / 8.5,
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
                      width: width / 9,
                      child: Text(
                        "Assigned to",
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
                    )
                    // SizedBox(
                    //   width: width / 10,
                    //   child: Text(
                    //     "Status",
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
                child: Scrollbar(
                  controller: verticalScrollCT,
                  thumbVisibility: true,
                  thickness: 8,
                  child: SingleChildScrollView(
                    controller: verticalScrollCT,
                    scrollDirection: Axis.vertical,
                    physics: const BouncingScrollPhysics(),
                    child: Consumer<BranchManagerProvider>(
                      builder: (context, tValue, _) {
                        if (tValue.isLoadingBranchFetchActivity) {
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
                        else if (tValue.filterBranchActivityList.isEmpty) {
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
                            children: List.generate(tValue.filterBranchActivityList.length, (index) {
                              var activity = tValue.filterBranchActivityList[index];
                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                              return TableRow(
                                decoration: BoxDecoration(
                                  color: colorRow,
                                ),
                                children: [
                                  tableCellText(('       ${activity.sl}').toString(), width, height, customHeight: height / 20),
                                  tableCellText(activity.agentName, width, height),
                                  tableCellText(activity.customerRegion, width, height),
                                  tableCellText(activity.customerRoute, width, height),
                                  tableCellText(activity.customerName, width, height),
                                  tableCellText(activity.customerId, width, height),
                                  tableCellText("${activity.customerPhoneNumber[0]?? '-'}", width, height),
                                  tableCellText(activity.deliveryDay, width, height),
                                  tableCellText(activity.dsrBottles, width, height),
                                  tableCellText(activity.fiveGallon, width, height),
                                  tableCellText(activity.minidispenser, width, height),
                                  tableCellText("${activity.streetName},${activity.mainRoad},${activity.landMark}", width, height),
                                  tableCellText(activity.customerBuildingName, width, height),
                                  tableCellText(activity.customerFloorNo, width, height),
                                  tableCellText(activity.customerRoomNo, width, height),
                                  tableCellText(activity.customerMessage, width, height),
                                  tableCellText(activity.assignedTo, width, height),
                                  tableCellText(activity.date, width, height),
                                  tableCellText(activity.time, width, height),
                                ],
                              );
                            }),
                          );
                        }

                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
  @override
  Widget build(BuildContext context) {
    BranchManagerProvider bmProvider = Provider.of<BranchManagerProvider>(
        context, listen: false);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<InventoryProvider>(
              builder: (context, inventoryPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 80,
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                          border: Border.all(color: whiteEBEB),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // Changes position of shadow
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            InkWell(
                                onTap: () {
                                  provider.backToPreviousScreen();
                                },
                                child: Image.asset(
                                  "assets/icons/navigate.png",
                                )),
                            Text_Widget(
                              text: "Tickets Raised",
                              fontSize: 18,
                              fontweight: FontWeight.w500,
                            )
                          ],
                        ),
                      ),

                      sizedBoxHT20,

                      Consumer<BranchManagerProvider>(
                        builder: (context, crmPro, child) {
                          return Row(
                            children: [
                              Expanded(
                                flex: 14,
                                child: Row(
                                  children: [
                                    // From Date Picker
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectFromDate(context,'TICKET');
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  crmPro.fromDateTextView,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    // To Date Picker
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectToDate(context,'TICKET');
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  crmPro.toDateTextView,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 16.0),
                                    //select week
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectWeek(context,'TICKET');
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                SizedBox(width:80,
                                                  child: Text(
                                                    crmPro.selectedWeek,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w400,
                                                      color: black1111,
                                                    ),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    //select month
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            crmPro.selectMonth(context,'TICKET');
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.grey),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: black5454,
                                                  size: 24,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                crmPro.selectedMonth,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: black1111,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(onPressed: (){
                                      bmProvider.clearDate();

                                    }, icon: Icon(Icons.refresh)),
                                    // SizedBox(width: 16.0),
                                    // Expanded(
                                    //   child: Container(
                                    //     height: 50,
                                    //     width: 200,
                                    //     decoration: BoxDecoration(
                                    //       borderRadius: BorderRadius.circular(20),
                                    //       color: whiteFFFF,
                                    //       border: Border.all(color: grey),
                                    //       boxShadow: [
                                    //         BoxShadow(
                                    //           color: Colors.grey.withOpacity(0.1),
                                    //           spreadRadius: 1,
                                    //           blurRadius: 2,
                                    //           offset: const Offset(0, 4),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     child: DropDownButton_Widget(
                                    //       items: ['Dubai', 'Ajman', 'Abu Dubai',],
                                    //       label: 'Select Region',
                                    //       fontSize: 12,
                                    //       fontWeight: wt400,
                                    //       textColor: black1111,
                                    //     ),
                                    //   ),
                                    // ),
                                    // SizedBox(width: 16.0),
                                    SizedBox(width: 150),

                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        width: 200,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: whiteFFFF,
                                          border: Border.all(color: grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: DropDownButton_Widget(
                                          items: ['106', '108', '109'],
                                          label: 'Select Route',
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          textColor: black1111,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),
                                    // DropDownButton Widget

                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        width: 200,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: whiteFFFF,
                                          border: Border.all(color: grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.1),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: DropDownButton_Widget(
                                          items: [
                                            'Category1',
                                            'Category2',
                                            'Category3',
                                            'Category4'
                                          ],
                                          label: 'Select Category',
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          textColor: black1111,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.0),

                                    // Search Button
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 50),
                                      decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.search,
                                            color: whiteFFFF,
                                          ),
                                          SizedBox(width: 5),
                                          Text_Widget(
                                            text: 'Search',
                                            fontSize: 15,
                                            fontweight: FontWeight.w500,
                                            color: whiteF4F4,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      sizedBoxHT25,
                      Consumer<BranchManagerProvider>(
                        builder: (context,value,child) {
                          return Container(
                            width: 550, // Fixed width to make the container smaller
                            height: 50,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: grey),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(
                                      0, 4), // Changes position of shadow
                                ),
                              ],
                            ),
                            child: TextField(
                              onChanged: (data){
                                value.searchBranchActivities(data);
                              },
                              decoration: InputDecoration(
                                prefixIcon:
                                    Icon(Icons.search, color: grey9B9B, size: 20),
                                hintText: "Search Customer Name,Id",
                                hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 0, horizontal: 16),
                                alignLabelWithHint: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          );
                        }
                      ),
                      sizedBoxHT25,
                      Consumer<BranchManagerProvider>(
                        builder: (context,value,child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              buildInfoCard(
                                  title: "Total Tickets Raised", subtitle: '${value.totalTicketsRaisedBranchWise}'),
                              sizedBoxWT10,
                              buildInfoCard(
                                  title: "Resolved Balance", subtitle: '${value.ticketRaisedBranchResolvedCount}'),
                              sizedBoxWT10,
                              buildInfoCard(title: "Pending", subtitle:  '${value.ticketRaisedBranchPendingCount}'),
                              sizedBoxWT10,
                              InkWell(onTap: (){
                                value.generateTicketExcel(value.filterBranchActivityList);
                              },
                                  child: buildDownloadButton())
                            ],
                          );
                        }
                      ),

                      sizedBoxHT10,

                      // Data Table
                      Container(
                          height: height*0.5,width: width*0.8,
                          child: _buildDataTable( context)),

                      // Pagination
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: BranchManagerPaginationWidget(callType: "TICKET"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
