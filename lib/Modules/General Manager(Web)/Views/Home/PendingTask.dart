import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Branch Manager (web)/Branch Controller/branchControllers.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';

class pensingTaskGM extends StatelessWidget {
  pensingTaskGM({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT= ScrollController();

  @override
  Widget build(BuildContext context) {
    int selectedIndex = 0;

    final List<String> menuItems = [
      'Call Back',
      'Assigned to CC',
      'Product Wise'
    ];
    // final List<Icon> Icns = [
    //   Icon(Icons.phone,size: 20,),
    //   Icon(Icons.headset_mic_outlined,size: 20,),
    //   Icon(Icons.cancel_outlined,size: 20,),
    // ];
    final List<String> Icns = [
     "phone",
      "headset_mic_outlined",
      "cancel_outlined"
    ];

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            sizedBoxHT10,
            Container(
              // margin: EdgeInsets.symmetric(horizontal: 10),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: whiteF7F7,
                border: Border.all(color: grey9B9B, width: .225),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: whiteFFFF,
                    radius: 15,
                    child: Center(
                        child: Icon(Icons.arrow_back_ios_new, size: 12,)),
                  ),
                  sizedBoxWT15,
                  Text_Widget(text: "Pending Task",
                    fontSize: font18,
                    fontweight: FontWeight.w500,
                    color: black1111,)
                ],
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [

                Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusFromDate(context);
                        },
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xFF9B9B9B)),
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
                              Icon(Icons.calendar_month_outlined,
                                  color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text_Widget(text: "From Date",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,)
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxWT5,
                Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusToDate(context);
                        },
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xFF9B9B9B)),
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
                              Icon(Icons.calendar_month_outlined,
                                  color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text_Widget(text: "To Date",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,)
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxWT5,
                Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusWeekDate(context);
                        },
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xFF9B9B9B)),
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
                              Icon(Icons.calendar_month_outlined,
                                  color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text_Widget(text: "Select Week",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,)
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxWT5,
                Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusMonthDate(context);
                        },
                        child: Container(
                          width: width / 9.3,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Color(0xFF9B9B9B)),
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
                              Icon(Icons.calendar_month_outlined,
                                  color: Colors.black, size: width / 70),
                              SizedBox(width: 8),
                              Text_Widget(text: "Select Month",
                                fontSize: width / 118,
                                fontweight: FontWeight.w500,)
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxWT5,
                buildDropdownField(
                    'Select region',
                    ['Status 1', 'Status 2', 'Status 3'],
                    selectedRouteNotifier,
                        (value) {
                      print("Selected status: $value");
                    },
                    width / 9.3,
                    height / 17,
                    baseIconSize,
                    baseFontSize),
                sizedBoxWT150,
                sizedBoxWT58,
                sizedBoxWT8,
                buildDropdownField(
                    'Select Route',
                    ['Status 1', 'Status 2', 'Status 3'],
                    selectedRouteNotifier,
                        (value) {
                      print("Selected status: $value");
                    },
                    width / 9.3,
                    height / 17,
                    baseIconSize,
                    baseFontSize),
                sizedBoxWT5,
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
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
                        Icon(
                          Icons.search, color: whiteFFFF, size: width / 50,),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Search",
                          fontSize: width / 118,
                          fontweight: wt500,
                          color: Colors.white,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                // Replay button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  child: Container(
                    width: width / 30,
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
                    child: Icon(
                      Icons.replay, color: whiteFFFF, size: width / 50,),
                  ),
                )
              ],
            ),
            sizedBoxHT16,
            Row(
              children: [
                Container(
                  width: width / 2,
                  height: height / 15,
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
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search, color: grey9B9B, size: 17,),
                      hintText: "Search Customer Name, ID",
                      hintStyle: TextStyle(color: grey9B9B, fontSize: 15),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              sizedBoxWT80,
                sizedBoxWT15,
                Consumer<BranchController>(
                  builder: (context, branchValue, child){
                    return Expanded(
                      flex: 1,
                      child: Container(
                        height: 39,
                        padding: EdgeInsets.all(2),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: menuItems.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                branchValue.setSelectedIndex(index);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 13),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color:  branchValue.selectedIndex == index
                                      ? const Color(0xff008ED0)
                                      : Color(0xffFFFFff)
                                      .withOpacity(1),
                                  borderRadius:
                                  BorderRadius.circular(15),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                    getIconData(Icns[index]), // Dynamically get IconData
                                color: branchValue.selectedIndex == index
                                    ? Colors.white
                                    : Colors.black,      // Set icon color as needed
                                size: 20.0,               // Set icon size
                              ),
                                    sizedBoxWT5,
                                    Text(
                                      menuItems[index],
                                      style: TextStyle(
                                        color:branchValue.selectedIndex == index
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: font14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }

                ),
              ],
            ),
            sizedBoxHT15,
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: height / 12.5,
                  width: width / 3.8,
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(text: "Total Split Account",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,),
                        sizedBoxHT5,
                        Text_Widget(text: "60",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 3.8,
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(text: "Active",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,),
                        sizedBoxHT5,
                        Text_Widget(text: "40",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 3.8,
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(text: "Pending",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,),
                        sizedBoxHT5,
                        Text_Widget(text: "20",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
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
                      Image.asset(
                        "assets/images/excel icon.png", scale: 4.5,),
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
              ],
            ),
            sizedBoxHT20,
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                height: height / 1.2,
                // width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: Consumer<MainProvider>(
                          builder: (context, val, child) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        color: tableblue,
                                        borderRadius: BorderRadius.circular(8)
                                    ),
                                    height: 54,
                                    padding: EdgeInsets.only(left: 15),
                                    // width: width,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start,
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
                                          width: width / 10,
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
                                          width: width / 10,
                                          child: Text(
                                            "Route",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),),
                                        SizedBox(
                                          width: width / 9,
                                          child: Text(
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120,
                                              ),
                                              "Agent Name"),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: width / 120,
                                              ),
                                              "Customer Type"),
                                        ),
                                        SizedBox(
                                          width: width / 7,
                                          child: Text(
                                            "Existing Customer Name",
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
                                            "Building Name",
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
                                            "Floor Number",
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
                                            "Room Number",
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
                                            "New Customer Name",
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
                                            "Route",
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
                                            "Region",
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
                                            "Building Name",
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
                                          width: width / 9,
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
                                            "Edit",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width / 120,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: width / 10,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .start,
                                            children: [
                                              Text(
                                                "Status",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: width / 120,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 8,
                                              ),
                                              Image.asset(
                                                "assets/images/sort icon.png",
                                                scale: height / 125,)
                                            ],
                                          ),
                                        ),
                                        Scrollbar(
                                          controller: verticalScrollCT,
                                          scrollbarOrientation:
                                          ScrollbarOrientation.right,
                                          thumbVisibility: true,
                                          thickness: 8,
                                          child: SingleChildScrollView(
                                            controller: verticalScrollCT,
                                            physics:
                                            const BouncingScrollPhysics(),
                                            padding:
                                            const EdgeInsets.only(left: 8),
                                            scrollDirection: Axis.vertical,
                                            child: child,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        child: Consumer<MainProvider>(
                                            builder: (context, val, _) {
                                              return Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(
                                                      width / 19),
                                                  1: FixedColumnWidth(
                                                      width / 10),
                                                  2: FixedColumnWidth(
                                                      width / 10),
                                                  3: FixedColumnWidth(
                                                      width / 9),
                                                  4: FixedColumnWidth(
                                                      width / 7),
                                                  5: FixedColumnWidth(
                                                      width / 7),
                                                  6: FixedColumnWidth(
                                                      width / 9),
                                                  7: FixedColumnWidth(
                                                      width / 9),
                                                  8: FixedColumnWidth(
                                                      width / 9.5),
                                                  9: FixedColumnWidth(
                                                      width / 9.5),
                                                  10: FixedColumnWidth(
                                                      width / 9),
                                                  11: FixedColumnWidth(
                                                      width / 8),
                                                  12: FixedColumnWidth(
                                                      width / 9),
                                                  13: FixedColumnWidth(
                                                      width / 7),
                                                  14: FixedColumnWidth(
                                                      width / 9),
                                                  15: FixedColumnWidth(
                                                      width / 8.5),
                                                  16: FixedColumnWidth(
                                                      width / 9),
                                                  17: FixedColumnWidth(
                                                      width / 10),
                                                  18: FixedColumnWidth(
                                                      width / 10),
                                                  19: FixedColumnWidth(
                                                      width / 9),
                                                  20: FixedColumnWidth(
                                                      width / 9),
                                                  21: FixedColumnWidth(
                                                      width / 9),
                                                  22: FixedColumnWidth(
                                                      width / 10),
                                                  23: FixedColumnWidth(
                                                      width / 10),
                                                },
                                                children: List.generate(
                                                    10, (index) {
                                                  Color colorRow = index
                                                      .isEven
                                                      ? Colors.white
                                                      : whiteF4F4;
                                                  return TableRow(
                                                    decoration: BoxDecoration(
                                                      color: colorRow,
                                                    ),
                                                    children: [
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 20,
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          child: Text(
                                                            "1",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Dubai",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "106",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Muhammed Faris",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Residence Customer",
                                                            // DateFormat('dd-MM-yyyy hh:mm a').format("f"),
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          child: Text(
                                                            "Aflah Shadil",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "10265",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .center,
                                                          height: height / 15,
                                                          child: Align(
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: Padding(
                                                              padding: const EdgeInsets
                                                                  .only(
                                                                  left: 15),
                                                              child: Text(
                                                                "+91564-45676",
                                                                style: GoogleFonts
                                                                    .poppins(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight: FontWeight
                                                                      .w500,
                                                                  fontSize: width /
                                                                      135,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          child: Text(
                                                            "Monday",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Shadiya STC",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "8",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "52",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Aflah Shadil",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "+91564-45676",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "106",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Monday",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Dubai",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Shadiya STC",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "8",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "52",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .only(left: 15),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "--------",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Text(
                                                            "Sales Manager",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: Colors
                                                                  .black,
                                                              fontWeight: FontWeight
                                                                  .w500,
                                                              fontSize: width /
                                                                  135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Container(
                                                            width: width / 18,
                                                            height: height /
                                                                26,
                                                            decoration: BoxDecoration(
                                                              color: blue8ED0,
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                  8),
                                                            ),
                                                            child: Center(
                                                                child: Text_Widget(
                                                                  text: "Edit",
                                                                  fontSize: width /
                                                                      135,
                                                                  color: Colors
                                                                      .white,)
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          height: height / 15,
                                                          child: Container(
                                                            width: width / 18,
                                                            height: height /
                                                                26,
                                                            decoration: BoxDecoration(
                                                              color: index ==
                                                                  1 ||
                                                                  index == 2
                                                                  ? webBC8
                                                                  : webFC7,
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                  12),
                                                            ),
                                                            child: Center(
                                                                child: Text_Widget(
                                                                  text: index ==
                                                                      1 ||
                                                                      index ==
                                                                          2
                                                                      ? "Pending"
                                                                      : "Active",
                                                                  fontSize: width /
                                                                      135,
                                                                  color: Colors
                                                                      .black,
                                                                  fontweight: FontWeight
                                                                      .w600,)
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),

                                              );
                                            })),
                                  ),
                                ],
                              ),
                            );
                          }
                      ),
                    ),
                    Consumer<MainProvider>(
                        builder: (context, val, child) {
                          return Container(
                            height: height / 12,
                            padding: EdgeInsets.only(left: height / 97),
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    val.previousPage();
                                  },
                                  child: Icon(
                                    Icons.arrow_back_ios_rounded, size: 15,),
                                ),
                                SizedBox(width: 20),
                                Row(
                                  children: [
                                    if (val.currentPage > 1)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          '1',
                                          style: TextStyle(
                                            fontWeight: 1 == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: 1 == val.currentPage
                                                ? Color(0xffEE2724)
                                                : Colors.black,
                                          ),
                                        ),
                                      ),
                                    if (val.currentPage > 2)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          '2',
                                          style: TextStyle(
                                            fontWeight: 2 == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: 2 == val.currentPage
                                                ? Color(0xffEE2724)
                                                : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.currentPage > 3 &&
                                        val.totalPages > 5)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text("..."),
                                      ),

                                    // This condition ensures we only show the previous pages relevant to the current page
                                    if (val.currentPage > 3)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          (val.currentPage - 2).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.currentPage -
                                                2) == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: (val.currentPage - 2) ==
                                                val.currentPage ? Color(
                                                0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),
                                    if (val.currentPage > 2)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          (val.currentPage - 1).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.currentPage -
                                                1) == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: (val.currentPage - 1) ==
                                                val.currentPage ? Color(
                                                0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: Text(
                                        val.currentPage.toString(),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xffEE2724),
                                        ),
                                      ),
                                    ),

                                    // Make sure to check totalPages to prevent index out of bounds
                                    if (val.currentPage < val.totalPages)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          (val.currentPage + 1).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.currentPage +
                                                1) == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: (val.currentPage + 1) ==
                                                val.currentPage ? Color(
                                                0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.currentPage < val.totalPages - 1)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          (val.currentPage + 2).toString(),
                                          style: TextStyle(
                                            fontWeight: (val.currentPage +
                                                2) == val.currentPage
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: (val.currentPage + 2) ==
                                                val.currentPage ? Color(
                                                0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),

                                    if (val.currentPage < val.totalPages - 3)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text("..."),
                                      ),
                                    if (val.totalPages > 5)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        child: Text(
                                          val.totalPages.toString(),
                                          style: TextStyle(
                                            fontWeight: val.currentPage ==
                                                val.totalPages ? FontWeight
                                                .bold : FontWeight.normal,
                                            color: val.currentPage ==
                                                val.totalPages ? Color(
                                                0xffEE2724) : Colors.black,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(width: 20),

                                InkWell(
                                  onTap: () {
                                    val.nextPage();
                                  },
                                  child: Icon(
                                    Icons.arrow_forward_ios_outlined,
                                    size: 15,),
                                ),
                              ],
                            ),
                          );
                        }
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }
  IconData getIconData(String iconName) {
    switch (iconName) {
      case "phone":
        return Icons.phone;
      case "headset_mic_outlined":
        return Icons.headset_mic_outlined;
      case "cancel_outlined":
        return Icons.cancel_outlined;
      default:
        return Icons.help; // Default icon if no match found
    }
  }
}
