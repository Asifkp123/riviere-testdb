import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';


    class ActivitiesNewcustomerTabScreenForCare extends StatelessWidget {
    ActivitiesNewcustomerTabScreenForCare({super.key});
    final ValueNotifier<String?> selectedRouteNotifier = ValueNotifier<String?>(null);
    final ValueNotifier<String?> selectedNewStatus = ValueNotifier<String?>('Select Status');
    final ScrollController verticalScrollCT = ScrollController();

    @override
    Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
    backgroundColor: whiteF4F4,
    body: Consumer<CustomerCareWebMainProvider>(
    builder: (context, provider, child) {
    return Column(
    children: [
    Row(
    children: [
    Container(
    width: width / 5.5,
    height: height / 17,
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
    controller: provider.activitySearchController,
    decoration: InputDecoration(
    prefixIcon: Icon(Icons.search, color: grey9B9B, size: width / 70),
    hintText: "Search Customer Name, ID",
    hintStyle: TextStyle(color: grey9B9B, fontSize: width / 125),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide.none,
    ),
    ),
    ),
    ),
    sizedBoxWT5,
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: () => provider.selectCusFromDate(context),
        child: Container(
          width: width / 9.3,
          height: height / 17,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
              SizedBox(width: 8),
              Text(formatDate(provider.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),

    sizedBoxWT5,
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    elevation: 0,
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    onPressed: () => provider.selectCusFromDate(context),
    child: Container(
    width: width / 9.3,
    height: height / 17,
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(30),
    border: Border.all(color: Colors.grey),
    boxShadow: [
    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
    ],
    ),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
    SizedBox(width: 8),
    Text(formatDate(provider.fromDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    elevation: 0,
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    onPressed: () => provider.selectCusToDate(context),
    child: Container(
    width: width / 9.3,
    height: height / 17,
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(30),
    border: Border.all(color: Colors.grey),
    boxShadow: [
    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
    BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
    ],
    ),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Icon(Icons.calendar_month_outlined, color: Colors.black, size: width / 70),
    SizedBox(width: 8),
    Text(formatDate(provider.toDate), style: TextStyle(fontSize: width / 118, fontWeight: FontWeight.w500)),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    buildDropdownField(
    'Select Region',
    provider.activityRegionList.map((e) => e.regionName).toList(),
    provider.selectedActivityRegion,
    (value) {
    provider.selectedActivityRegionn = value;
    WidgetsBinding.instance.addPostFrameCallback((_) {
    provider.fetchRoutesByRegion(value!);
    });
    print("Selected region: $value");
    },
    width / 9.3,
    height / 17,
    baseIconSize,
    baseFontSize,
    ),
    sizedBoxWT5,
    buildDropdownField(
    'Select Route',
    provider.routeList,
    provider.selectedActivityRoute,
    (value) {
    provider.selectedActivityRoutee = value;
    print("Selected route: $value");
    },
    width / 9.3,
    height / 17,
    baseIconSize,
    baseFontSize,
    ),
    sizedBoxWT5,
    buildDropdownField(
    'Status',
    ['Select Status', 'ACTIVE', 'PENDING'],
    selectedNewStatus,
    (value) {
    selectedNewStatus.value = value;
    print("Selected status: $value");
    },
    width / 9.3,
    height / 17,
    baseIconSize,
    baseFontSize,
    ),
    sizedBoxWT5,
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    elevation: 0,
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(30),
    ),
    ),
    onPressed: () {
    print("Newcustomer search clicked");
    provider.fetchInitalActivitySearch("NEW CUSTOMER");
    },
    child: Container(
    width: width / 10.5,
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
    Icon(Icons.search, color: whiteFFFF, size: width / 50),
    sizedBoxWT5,
    Text_Widget(
    text: "Search",
    fontSize: width / 118,
    fontweight: wt500,
    color: Colors.white,
    ),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    elevation: 0,
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(30),
    ),
    ),
    onPressed: () {
    provider.resetAndFetchActivities("NEW CUSTOMER");
    selectedNewStatus.value = 'Select Status';
    provider.setSelectedWeek('Select Week');
    },
    child: Container(
    width: width / 38,
    height: height / 17,
    decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: blue3F9D,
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
    child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
    ),
    ),
    ],
    ),
    sizedBoxHT16,
    Consumer<CustomerCareWebMainProvider>(
    builder: (context, value, child) {
    int activeCustomerCount = value.activityList.where((activity) => activity.customerStatus.toLowerCase() == "active").length;
    int pendingCount = value.activityList.length - activeCustomerCount;
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Container(
    height: height / 12.5,
    width: width / 3.8,
    decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
    child: Padding(
    padding: const EdgeInsets.all(5),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text_Widget(text: "Total Enquiries", fontSize: width / 138, fontweight: FontWeight.w500),
    sizedBoxHT5,
    Text_Widget(text: value.activityDocCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    Container(
    height: height / 12.5,
    width: width / 3.8,
    decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
    child: Padding(
    padding: const EdgeInsets.all(5),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text_Widget(text: "Active", fontSize: width / 138, fontweight: FontWeight.w500),
    sizedBoxHT5,
    Text_Widget(text: activeCustomerCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    Container(
    height: height / 12.5,
    width: width / 3.8,
    decoration: BoxDecoration(color: blueF3FF, borderRadius: BorderRadius.circular(8)),
    child: Padding(
    padding: const EdgeInsets.all(5),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text_Widget(text: "Pending", fontSize: width / 138, fontweight: FontWeight.w500),
    sizedBoxHT5,
    Text_Widget(text: pendingCount.toString(), fontSize: width / 98, fontweight: FontWeight.w700, color: blue3F9D),
    ],
    ),
    ),
    ),
    sizedBoxWT5,
    InkWell(
    onTap: () {
    value.exportActivityReportToExcel("NEW CUSTOMER");
    },
    child: Container(
    height: height / 12.5,
    width: width / 7.5,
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
    Image.asset("assets/images/excel icon.png", scale: 4.5),
    sizedBoxWT5,
    Text_Widget(
    text: "Download",
    fontSize: width / 108,
    fontweight: wt500,
    color: Colors.white,
    ),
    ],
    ),
    ),
    ),
    ],
    );
    },
    ),
    sizedBoxHT20,
    Flexible(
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
    child: Consumer<CustomerCareWebMainProvider>(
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
    "SL.No",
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
    mainAxisAlignment: MainAxisAlignment.start,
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
    Image.asset("assets/images/sort icon.png", scale: height / 125),
    ],
    ),
    ),
    SizedBox(
    width: width / 9,
    child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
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
    width: width / 10,
    child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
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
    Image.asset("assets/images/sort icon.png", scale: height / 125),
    ],
    ),
    ),
    SizedBox(
    width: width / 10,
    child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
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
    Image.asset("assets/images/sort icon.png", scale: height / 125),
    ],
    ),
    ),
    SizedBox(
    width: width / 10,
    child: Text(
    "Call",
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
    child: Consumer<CustomerCareWebMainProvider>(
    builder: (context, tVal, _) {
    if (tVal.activityList.isEmpty) {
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
    }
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
    children: List.generate(tVal.activityList.length, (index) {
    var activity = tVal.activityList[index];
    Color colorRow = index.isEven ? Colors.white : whiteF4F4;
    return TableRow(
    decoration: BoxDecoration(
    color: colorRow,
    ),
    children: [
    tableCellText((activity.sl).toString(), width, height, customHeight: height / 20),
    tableCellText(activity.agentName, width, height),
    tableCellText(activity.customerRegion, width, height),
    tableCellText(activity.customerRoute, width, height),
    tableCellText(activity.customerName, width, height),
    tableCellText(activity.customerId, width, height),
    tableCellText("+ ${activity.customerPhoneNumber}", width, height),
    tableCellText(activity.deliveryDay, width, height),
    tableCellText(activity.dsrBottles, width, height),
    tableCellText("${activity.streetName},${activity.mainRoad},${activity.landMark}", width, height),
    tableCellText(activity.customerBuildingName, width, height),
    tableCellText(activity.customerFloorNo, width, height),
    tableCellText(activity.customerRoomNo, width, height),
    tableCellText(activity.date, width, height),
    tableCellText(activity.deliveryDate, width, height),
    tableCellText(activity.fiveGallon, width, height),
    tableCellText(activity.minidispenser, width, height),
    tableCellText(activity.assignedTo, width, height),
    TableCell(
    child: Container(
    alignment: Alignment.centerLeft,
    height: height / 15,
    child: Container(
    width: width / 18,
    height: height / 26,
    decoration: BoxDecoration(
    color: activity.customerStatus.toLowerCase() == "active" ? webFC7 : webBC8,
    borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
    child: Text_Widget(
    text: activity.customerStatus,
    fontSize: width / 135,
    color: Colors.black,
    fontweight: FontWeight.w500,
    ),
    ),
    ),
    ),
    ),
    TableCell(
    child: Container(
    alignment: Alignment.centerLeft,
    height: height / 15,
    child: Container(
    width: width / 18,
    height: height / 26,
    decoration: BoxDecoration(
    color: Colors.blueAccent,
    borderRadius: BorderRadius.circular(8),
    ),
    child: Center(
    child: Text_Widget(
    text: "Call",
    fontSize: width / 135,
    color: Colors.white,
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
    PaginationWidget(callType: "NEW CUSTOMER"),
    ],
    ),
    ),
    ),
    ],
    );
    },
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

    String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "Select Date";
    }
    }