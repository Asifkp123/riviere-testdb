import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/phoneorders_branch.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales_branchscreen.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../Branch Controller/branchProvider.dart';
import 'activity_screen.dart';

class CustomerDetailsscreen extends StatelessWidget {
  CustomerDetailsscreen({super.key});

  final List<Map<String, dynamic>> data = [
    {
      "image": 'assets/web/storeManager/phnorders.png',
      "text": 'Phone Order',
    },
    {
      "image": 'assets/web/storeManager/shiftloc.png',
      "text": 'Shift Location',
    },
    {
      "image": 'assets/web/storeManager/markvac.png',
      "text": 'Mark Vacation',
    },
    {
      "image": 'assets/web/storeManager/deact.png',
      "text": 'Deactive Customer',
    },
  ];

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> expandedIndex = ValueNotifier<int>(-1);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                height: 60,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                    color: Colors
                        .transparent, // Changed transparent to Colors.transparent
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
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
                            boxShadow: [
                              BoxShadow(
                                color: Color(
                                    0x14000000), // #00000014 in ARGB format
                                blurRadius: 16.0, // Similar to the blur effect
                                spreadRadius: 0.0, // No spread
                                offset:
                                    Offset(0, 0), // x and y offset (0px 0px)
                              ),
                            ],
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 16,
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      flex: 3,
                      child: Text_Widget(
                        text: "Customer Details",
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: width,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.30),
                    width: 1,
                  ),
                ),
                child: Consumer<BranchProvider>(builder: (context, val, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Muhammed Faris kk",
                                fontSize: 18,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 5),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: blueDBF3),
                                child: Text_Widget(
                                  text: "Residence Customer",
                                  fontSize: 12,
                                  fontweight: FontWeight.w600,
                                  color: blue2C3F,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: green35CB),
                            child: Icon(
                              Icons.phone,
                              color: whiteFFFF,
                              size: 20,
                            ),
                          ),
                          sizedBoxWT8,
                          Image.asset(
                            "assets/whatsAppButton.png",
                            scale: 2.45,
                          ),
                          sizedBoxWT8,
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                color: blue008E),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.edit_outlined,
                                  color: whiteFFFF,
                                  size: 18,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "Edit",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT25,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Customer Status",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "Active",
                                fontSize: 16,
                                fontweight: FontWeight.w700,
                                color: green35CB,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "Phone Number 1",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "+0548392323",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "Phone Number 2",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "+0548392323",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              val.isExpanded == true
                                  ? SizedBox()
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Customer ID",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "10250",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Email",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "customer@gmail.com",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Street Name",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Street Name",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Sales Executive",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Executive Name",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Building Number",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "80",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Previous Supplier",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Rainbow Water LLC",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Weekly Average Consumption",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "14",
                                fontSize: 16,
                                fontweight: FontWeight.w700,
                                color: blue008E,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "Phone Number 2",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "+0548392323",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "WhatsApp Number",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "+0548392323",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              val.isExpanded == true
                                  ? SizedBox()
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Service Day",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Monday",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Region",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Dubai",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Main Road",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Main Road",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Salesman",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Salesman Name",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Floor",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "12",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Previous Weekly Consumption",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "5",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    )
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Customer Prize",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "6.5 AED",
                                fontSize: 12,
                                fontweight: FontWeight.w700,
                                color: blue2C3F,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "Phone Number 3",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "+0548392323",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              Text_Widget(
                                text: "Joining Date",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "10/12/2024",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT25,
                              val.isExpanded == true
                                  ? SizedBox()
                                  : Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Next Service Date",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "10/12/2024",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Location Name",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Dubai",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Landmark",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Landmark",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Building Name",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Shadhiya STC Building",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT25,
                                        Text_Widget(
                                          text: "Room Number",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "313",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        SizedBox(
                                          height: 70,
                                        )
                                      ],
                                    )
                            ],
                          ),
                        ],
                      ),
                      val.isExpanded == true
                          ? SizedBox()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT25,
                                Text_Widget(
                                  text: "Remarks",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                sizedBoxHT8,
                                Text_Widget(
                                  text:
                                      "Business customer - deliver during office hours (10 AM - 4 PM)",
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                sizedBoxHT15,
                              ],
                            ),
                      InkWell(
                        onTap: () {
                          val.toggle();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          width: width,
                          decoration: BoxDecoration(
                              color: greyF4F4,
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(16),
                                bottomLeft: Radius.circular(16),
                              )),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.unfold_less,
                                color: blue2C3F,
                                size: 15,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                text:
                                    val.isExpanded ? "Show more" : "Show less",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: blue2C3F,
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  );
                }),
              ),
              sizedBoxHT15,
              InkWell(
                onTap: () {
                  callNext(ActivityScreenBranch(), context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                  width: width,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(
                        color: greyEBEB,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Activity",
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black,
                        size: 15,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              InkWell(
                onTap: () {
                  callNext(SalesBranchscreen(), context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                  width: width,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(
                        color: greyEBEB,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Sales",
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black,
                        size: 15,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              ListView.builder(
                  itemCount: data.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final items = data[index];
                    return InkWell(
                      onTap: () {
                        if (index == 0) {
                          callNext(PhoneordersBranch(), context);
                        } else if (index == 1) {
                          alertShiftloc(context);
                        } else if (index == 2) {
                          alertmarkvacation(context);
                        } else if (index == 3) {
                          alertDeact(context);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(
                              color: greyEBEB,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: Image.asset(
                                items["image"],
                                scale: 5,
                              ),
                            ),
                            Text_Widget(
                              text: items["text"],
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: black1111,
                            ),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.black,
                              size: 15,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ],
          ),
        ),
      ),
    );
  }
}

void alertShiftloc(
  BuildContext context,
) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text_Widget(
        textAlign: TextAlign.center,
        text: "Shift Location",
        fontSize: 14,
        fontweight: FontWeight.w600,
        color: black1111,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      backgroundColor: greyF4F4,
      content: Form(
        key: formKey,
        child: Container(
          height: 280,
          width: width / 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text_Widget(
                  text: "Customer ID/Mobile Number",
                  fontSize: 12,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),
              ),
              Container(
                width: width,
                decoration: BoxDecoration(
                    color: Colors.white, // Background color of the container
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0A000000), // #0000000A in ARGB format
                        blurRadius: 15.0, // Similar to the blur effect
                        spreadRadius: 0.0, // No spread
                        offset: Offset(0, 0), // x and y offset (0px 0px)
                      ),
                    ],
                    borderRadius: BorderRadius.circular(14)),
                child: TextFormField(
                  decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      border: InputBorder.none),
                  style: TextStyle(fontSize: 15),
                ),
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text_Widget(
                  text: "Building Name",
                  fontSize: 12,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),
              ),
              Container(
                width: width,
                decoration: BoxDecoration(
                    color: Colors.white, // Background color of the container
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0A000000), // #0000000A in ARGB format
                        blurRadius: 15.0, // Similar to the blur effect
                        spreadRadius: 0.0, // No spread
                        offset: Offset(0, 0), // x and y offset (0px 0px)
                      ),
                    ],
                    borderRadius: BorderRadius.circular(14)),
                child: TextFormField(
                  decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      border: InputBorder.none),
                  style: TextStyle(fontSize: 15),
                ),
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text_Widget(
                            text: "Floor",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ),
                        Container(
                          // width: width,
                          decoration: BoxDecoration(
                              color: Colors
                                  .white, // Background color of the container
                              boxShadow: [
                                BoxShadow(
                                  color: Color(
                                      0x0A000000), // #0000000A in ARGB format
                                  blurRadius:
                                      15.0, // Similar to the blur effect
                                  spreadRadius: 0.0, // No spread
                                  offset:
                                      Offset(0, 0), // x and y offset (0px 0px)
                                ),
                              ],
                              borderRadius: BorderRadius.circular(14)),
                          child: TextFormField(
                            decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                border: InputBorder.none),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxWT5,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text_Widget(
                            text: "Building Name",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ),
                        Container(
                          // width: width,
                          decoration: BoxDecoration(
                              color: Colors
                                  .white, // Background color of the container
                              boxShadow: [
                                BoxShadow(
                                  color: Color(
                                      0x0A000000), // #0000000A in ARGB format
                                  blurRadius:
                                      15.0, // Similar to the blur effect
                                  spreadRadius: 0.0, // No spread
                                  offset:
                                      Offset(0, 0), // x and y offset (0px 0px)
                                ),
                              ],
                              borderRadius: BorderRadius.circular(14)),
                          child: TextFormField(
                            decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                border: InputBorder.none),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(
                        color: blue2C3F,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Cancel",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT5,
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: blue2C3F, borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Submit",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void alertmarkvacation(
  BuildContext context,
) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text_Widget(
        textAlign: TextAlign.center,
        text: "Mark Vacation",
        fontSize: 17,
        fontweight: FontWeight.w600,
        color: black1111,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      backgroundColor: greyF4F4,
      content: Form(
        key: formKey,
        child: Container(
          height: 130,
          width: width / 2,
          child: Consumer<BranchProvider>(builder: (context, val, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  width: width,
                  decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0A000000), // #0000000A in ARGB format
                          blurRadius: 15.0, // Similar to the blur effect
                          spreadRadius: 0.0, // No spread
                          offset: Offset(0, 0), // x and y offset (0px 0px)
                        ),
                      ],
                      borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: val.fromDate != null
                            ? DateFormat('dd-MM-yyyy').format(val.fromDate!)
                            : 'From Date',
                        fontSize: 14,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      InkWell(
                        onTap: () {
                          val.selectFromDate(context);
                        },
                        child: Icon(
                          Icons.calendar_month,
                          size: 20,
                          color: blue2C3F,
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  width: width,
                  decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0A000000), // #0000000A in ARGB format
                          blurRadius: 15.0, // Similar to the blur effect
                          spreadRadius: 0.0, // No spread
                          offset: Offset(0, 0), // x and y offset (0px 0px)
                        ),
                      ],
                      borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: val.toDate != null
                            ? DateFormat('dd-MM-yyyy').format(val.toDate!)
                            : 'To Date',
                        fontSize: 14,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      InkWell(
                        onTap: () {
                          val.selectToDate(context);
                        },
                        child: Icon(
                          Icons.calendar_month,
                          size: 20,
                          color: blue2C3F,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(
                      color: blue2C3F,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Cancel",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT5,

            // Submit Button with Selector
            Selector<CustomerCareWebMainProvider, bool>(
              selector: (_, provider) => provider.vacationFromDate != null && provider.vacationToDate != null,
              builder: (context, isEnabled, child) {
                return Expanded(
                  child: TextButton(
                    onPressed: isEnabled ? () async {
                      print("asdfsfvssdadfsdf");
                      // final provider = context.read<CustomerCareWebMainProvider>();
                      // final success = await provider.markCustomerVacation(customer);
                      // Navigator.pop(context);
                      //
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(
                      //     content: Text(success
                      //         ? 'Vacation marked successfully'
                      //         : 'Failed to mark vacation'),
                      //     backgroundColor: success ? Colors.green : Colors.red,
                      //     duration: Duration(seconds: 2),
                      //   ),
                      // );
                    }
                        : null, // Disable button when dates are not selected
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isEnabled ? blue2C3F : Colors.grey, // Change color based on enabled state
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Submit",
                            fontSize: 14,
                            fontweight: FontWeight.w600,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    ),
  );
}

void alertDeact(
  BuildContext context,
) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text_Widget(
        textAlign: TextAlign.center,
        text: "Deactivate Customer",
        fontSize: 18,
        fontweight: FontWeight.w600,
        color: redB0004,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      backgroundColor: greyF4F4,
      content: Form(
        key: formKey,
        child: Container(
          height: 80,
          width: width / 2,
          child: Consumer<BranchProvider>(builder: (context, val, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text_Widget(
                  textAlign: TextAlign.center,
                  text: "Are you sure you want to deactivate the customer?\n"
                      "If deactivated, the customer will not receive water supply",
                  fontSize: 12,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
              ],
            );
          }),
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(
                        color: blue2C3F,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Cancel",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT5,
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: redB0004, borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Deactivate",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
