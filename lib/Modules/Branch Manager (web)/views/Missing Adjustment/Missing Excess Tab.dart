import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../Widgets/Route DropDown.dart';
import '../../Widgets/Tab Bar For Missing,Excess.dart';

class MissingAdjustment extends StatelessWidget {
  const MissingAdjustment({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Consumer<BranchController>(
        builder: (context1,branchValue,child) {
          return Consumer<MainProvider>(
            builder: (context2,mainPro,child) {
              return Consumer<BranchController>(
                builder: (context3,value,child) {
                  String selectedCategory =
                      value.selectedRouteCategoryForMissingOrExcessAdjust;

                  double dateContainerWidth = selectedCategory == 'Excess'
                      ? width / 4
                      : width / 10.14;
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        sizedBoxHT16,
                        Container(
                          child:Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 17),
                            child: Container(
                              height: 60,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                  )
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      back(context);
                                    },
                                    child: Container(
                                      height: 30,
                                      width: 30,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border:  Border.all(
                                              color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                          ),
                                          shape: BoxShape.circle
                                      ),
                                      child: Icon(
                                        Icons.arrow_back_ios_new,
                                        color: grey4F4F,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT15,
                                  Text_Widget(
                                    text: "Missing Adjustment",
                                    fontSize: 13,
                                    fontweight: FontWeight.w600,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        sizedBoxHT15,
                        Padding(
                          padding:  EdgeInsets.symmetric(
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
                                    color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                )
                            ),
                            child: Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 12),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding:  EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 4,
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: SizedBox(
                                            width: width / 2.31,
                                            child: CustomToggleBrachSwitchForRoute(
                                              selectedContainerColor: blue8ED0,
                                              categories: const ['Missing', 'Excess'],
                                              selectedCategory: selectedCategory,
                                              onCategorySelected: (category) {
                                                value.setRouteCategoryForMissingOrExcessAdjust(category);
                                              },
                                              onToggleIndexChanged: (index) {
                                                value.setPageIndex;
                                              },
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child:
                                              Row(
                                                children: [
                                                  Flexible(
                                                    flex: 1,
                                                    child: Container(
                                                      padding: EdgeInsets.symmetric(vertical: 3),
                                                        width: 150,
                                                        decoration: BoxDecoration(
                                                            color: Colors.transparent,
                                                            borderRadius:
                                                            BorderRadius.circular(14),
                                                            border: Border.all(
                                                                color: CupertinoColors
                                                                    .inactiveGray
                                                                    .withOpacity(0.34),
                                                                width: 1)),
                                                        child: const RoutDropDownButton_Widget(
                                                          items: ["Route 109", 'Route 110', 'Route 112'],
                                                          label: 'Route 109',
                                                          textColor: black1111,
                                                        )),
                                                  ),
                                                  sizedBoxWT30,
                                                  Flexible(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () =>
                                                          branchValue.fromeDatepickerForMissingpage(context),
                                                      child: Container(
                                                        width: 150,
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
                                                          MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            branchValue.selectedFromDateMissingpage !=
                                                                null
                                                                ? Text(DateFormat('dd/MM/yyyy')
                                                                .format(branchValue
                                                                .selectedFromDateMissingpage!))
                                                                : Text("From Date",
                                                                style: GoogleFonts.poppins(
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
                                                  ),
                                                  sizedBoxWT30,
                                                  Flexible(
                                                    flex: 1,
                                                    child: InkWell(
                                                      onTap: () =>
                                                          branchValue.ToDatepickerForMissingpage(context),
                                                      child: Container(
                                                        width: 150,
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
                                                          MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            branchValue.selectedToDateMissingpage !=
                                                                null
                                                                ? Text(DateFormat('dd/MM/yyyy')
                                                                .format(branchValue
                                                                .selectedToDateMissingpage!))
                                                                : Text("To Date",
                                                                style: GoogleFonts.poppins(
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
                                                  ),
                                                ],
                                              ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Padding(
                                      padding:  EdgeInsets.symmetric(horizontal: 4),
                                      child: Align(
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
                                            sizedBoxWT20,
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
                                      ),
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: EdgeInsets.only(right: 88),
                                      child: SizedBox(
                                        height: height,
                                        child: MasonryGridView(
                                          gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                          ),
                                          children: List.generate(5, (index){
                                            if(index ==0){
                                              return Column(
                                                children: [
                                                  sizedBoxHT10,
                                                  Container(
                                                    width: 540,
                                                    height: 115,
                                                    decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                      borderRadius: BorderRadius.circular(10),
                                                      border: Border.all(
                                                        color: CupertinoColors.inactiveGray.withOpacity(0.34),
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Flexible(
                                                            child: Row(
                                                              children: [
                                                                Image.asset(
                                                                  "assets/icons/routeIcon.png",
                                                                  scale: 3,
                                                                ),
                                                                sizedBoxWT8,
                                                                Text(
                                                                  "Route 105",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600,
                                                                  ),
                                                                ),
                                                                Spacer(),
                                                                RichText(
                                                                  text: TextSpan(
                                                                    style: GoogleFonts.poppins(
                                                                      fontSize: font13,
                                                                    ),
                                                                    children: [
                                                                      TextSpan(
                                                                        text: "60 AED ",
                                                                        style: TextStyle(color: Colors.green, fontWeight: wt400),
                                                                      ),
                                                                      TextSpan(
                                                                        text: "- ",
                                                                        style: TextStyle(color: Colors.black, fontWeight: wt400),
                                                                      ),
                                                                      TextSpan(
                                                                        text: "40 AED ",
                                                                        style: TextStyle(color: Colors.red, fontWeight: wt400),
                                                                      ),
                                                                      TextSpan(
                                                                        text: "= ",
                                                                        style: TextStyle(color: Colors.black),
                                                                      ),
                                                                      TextSpan(
                                                                        text: "20 AED",
                                                                        style: TextStyle(color: Colors.black, fontWeight: wt400),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Text(
                                                            "23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: font13,
                                                              color: Colors.grey.withOpacity(1),
                                                              fontWeight: wt300,
                                                            ),
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xEBEBEB).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Adjusted",
                                                                style: TextStyle(
                                                                  color: Colors.black,
                                                                  fontSize: 12,
                                                                  fontWeight: wt600,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),

                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  // second Container...........
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "60 AED ",
                                                                      style: TextStyle(color: Colors.green),
                                                                    ),
                                                                    TextSpan(
                                                                      text: "- ",
                                                                      style: TextStyle(color: Colors.black),
                                                                    ),
                                                                    TextSpan(
                                                                      text: "40 AED ",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                    TextSpan(
                                                                      text: "= ",
                                                                      style: TextStyle(color: Colors.black),
                                                                    ),
                                                                    TextSpan(
                                                                      text: "20 AED",
                                                                      style: TextStyle(color: Colors.black),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  // tird type Container
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "40 AED",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "40 AED",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                ],
                                              );
                                            }
                                            else if(index ==1){
                                            return  Column(
                                              children: [
                                                sizedBoxHT15,
                                                Container(
                                                  width: 540,
                                                  height: 170,
                                                  decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                      borderRadius: BorderRadius.circular(10),
                                                      border: Border.all(
                                                          color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                      )
                                                  ),
                                                  child: Padding(
                                                    padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                            sizedBoxWT8,
                                                            Text("Route 106",
                                                              style: GoogleFonts.poppins(
                                                                  fontSize: font13,
                                                                  color: Colors.black,
                                                                  fontWeight: wt600
                                                              ),
                                                            ),
                                                            Spacer(),
                                                            RichText(
                                                              text: TextSpan(
                                                                style: GoogleFonts.poppins(
                                                                  fontSize: font13, // Your predefined font size
                                                                ),
                                                                children: [
                                                                  TextSpan(
                                                                    text: "40 AED",
                                                                    style: TextStyle(color: Colors.red),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),

                                                          ],
                                                        ),
                                                        sizedBoxHT5,
                                                        Text("23/08/2025",
                                                          style: GoogleFonts.poppins(
                                                              fontSize: font13,
                                                              color: Colors.grey.withOpacity(1),
                                                              fontWeight: wt300
                                                          ),
                                                        ),
                                                        sizedBoxHT5,
                                                        Divider(
                                                          color: Colors.grey.withOpacity(0.56),
                                                          thickness: 1,
                                                          indent: 5,
                                                          endIndent: 5,
                                                        ),
                                                        sizedBoxHT5,
                                                        Row(
                                                          children: [
                                                            Text("Filled Five Gallon Bottle",
                                                              style: GoogleFonts.poppins(
                                                                  fontSize: font13,
                                                                  color: Colors.black,
                                                                  fontWeight: wt400
                                                              ),
                                                            ),

                                                            // increment and decrement
                                                            Spacer(),
                                                            Center(
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                  SizedBox(
                                                                    width: 30,
                                                                    height: 30,
                                                                    child: IconButton(
                                                                      padding: EdgeInsets.zero,
                                                                      constraints: BoxConstraints(),
                                                                      onPressed: () => branchValue.decrement(),
                                                                      icon: Center(child: Icon(Icons.remove)),
                                                                      color: Colors.black,
                                                                      style: ButtonStyle(
                                                                        backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                        shape: MaterialStateProperty.all(
                                                                          CircleBorder(),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(width: 20),
                                                                  // Counter Text
                                                                  Text(
                                                                    branchValue.value.toString(),
                                                                    style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                  ),
                                                                  SizedBox(width: 20),
                                                                  // Increment Button
                                                                  SizedBox(
                                                                    width: 30,
                                                                    height: 30,
                                                                    child: IconButton(
                                                                      padding: EdgeInsets.zero,
                                                                      constraints: BoxConstraints(),
                                                                      onPressed: () => branchValue.increment(),
                                                                      icon: Icon(Icons.add),
                                                                      color: Colors.black,
                                                                      style: ButtonStyle(
                                                                        backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                        shape: MaterialStateProperty.all(
                                                                          CircleBorder(),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                        sizedBoxHT10,
                                                        Center(
                                                          child: Container(
                                                            width: 500,
                                                            height: 37,
                                                            decoration: BoxDecoration(
                                                              color: Color(0xff008ED0).withOpacity(1),
                                                              borderRadius: BorderRadius.circular(17),
                                                            ),
                                                            alignment: Alignment.center,
                                                            child: Text(
                                                              "Send Approval Request",
                                                              style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: 12,
                                                                fontWeight: wt400,
                                                              ),
                                                              textAlign: TextAlign.center,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                            }
                                            else if(index ==2){
                                              return  Column(
                                                children: [
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "40 AED",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }
                                            else if(index ==3){
                                              return  Column(
                                                children: [
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "40 AED",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }
                                            else if(index ==4){
                                              return  Column(
                                                children: [
                                                  sizedBoxHT15,
                                                  Container(
                                                    width: 540,
                                                    height: 170,
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius: BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                                                        )
                                                    ),
                                                    child: Padding(
                                                      padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                                              sizedBoxWT8,
                                                              Text("Route 106",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt600
                                                                ),
                                                              ),
                                                              Spacer(),
                                                              RichText(
                                                                text: TextSpan(
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: font13, // Your predefined font size
                                                                  ),
                                                                  children: [
                                                                    TextSpan(
                                                                      text: "40 AED",
                                                                      style: TextStyle(color: Colors.red),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),

                                                            ],
                                                          ),
                                                          sizedBoxHT5,
                                                          Text("23/08/2025",
                                                            style: GoogleFonts.poppins(
                                                                fontSize: font13,
                                                                color: Colors.grey.withOpacity(1),
                                                                fontWeight: wt300
                                                            ),
                                                          ),
                                                          sizedBoxHT5,
                                                          Divider(
                                                            color: Colors.grey.withOpacity(0.56),
                                                            thickness: 1,
                                                            indent: 5,
                                                            endIndent: 5,
                                                          ),
                                                          sizedBoxHT5,
                                                          Row(
                                                            children: [
                                                              Text("Filled Five Gallon Bottle",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: font13,
                                                                    color: Colors.black,
                                                                    fontWeight: wt400
                                                                ),
                                                              ),

                                                              // increment and decrement
                                                              Spacer(),
                                                              Center(
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.decrement(),
                                                                        icon: Center(child: Icon(Icons.remove)),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Counter Text
                                                                    Text(
                                                                      branchValue.value.toString(),
                                                                      style: TextStyle(fontSize: font16, fontWeight:wt400),
                                                                    ),
                                                                    SizedBox(width: 20),
                                                                    // Increment Button
                                                                    SizedBox(
                                                                      width: 30,
                                                                      height: 30,
                                                                      child: IconButton(
                                                                        padding: EdgeInsets.zero,
                                                                        constraints: BoxConstraints(),
                                                                        onPressed: () => branchValue.increment(),
                                                                        icon: Icon(Icons.add),
                                                                        color: Colors.black,
                                                                        style: ButtonStyle(
                                                                          backgroundColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
                                                                          shape: MaterialStateProperty.all(
                                                                            CircleBorder(),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          sizedBoxHT10,
                                                          Center(
                                                            child: Container(
                                                              width: 500,
                                                              height: 37,
                                                              decoration: BoxDecoration(
                                                                color: Color(0xff008ED0).withOpacity(1),
                                                                borderRadius: BorderRadius.circular(17),
                                                              ),
                                                              alignment: Alignment.center,
                                                              child: Text(
                                                                "Send Approval Request",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                  fontSize: 12,
                                                                  fontWeight: wt400,
                                                                ),
                                                                textAlign: TextAlign.center,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }
                                            return Container();
                                          }),
                                        ),
                                      ),
                                    )

                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
              );
            }
          );
        }
      ),
    );
  }
}
