import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/penalty_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salebyoffline_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salebyonline_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salesbycard_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salesbycash_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salesbycredit_GM.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/Widget/Container Widgets.dart';
import 'companyadjustment.dart';

Widget SalesReportDashboardGeneral(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return SingleChildScrollView(
    child: Column(
      children: [
        // Open and Close Status Row
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Store Status
            Flexible(
              child: Container(
                height: height / 28.1,
                width: width / 2.12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: green00B315.withOpacity(0.10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(text: 'Store Status : ', fontSize: 14),
                    Text_Widget(
                      text: 'Closed',
                      color: Colors.green.shade700,
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
            ),
            // Account Status
            Container(
              height: height / 28.1,
              width: width / 2.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: green00B315.withOpacity(0.10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(text: 'Account Status : ', fontSize: 14),
                  Text_Widget(
                    text: 'Closed',
                    fontSize: 14,
                    fontweight: FontWeight.w600,
                    color: Colors.green.shade700,
                  ),
                ],
              ),
            ),
          ],
        ),
        // Total Sales Amount Container
        Center(
          child: Container(
            height: height / 8.3,
            width: width / 1.05,
            margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 0.6,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text_Widget(
                  text: '1,360 AED',
                  fontSize: 26,
                  fontweight: FontWeight.w800,
                  color: Colors.blue.shade900,
                ),
                Text_Widget(
                  text: 'Total Sales Amount',
                  fontSize: 12,
                  fontweight: FontWeight.w500,
                  color: Colors.blue.shade900,
                ),
              ],
            ),
          ),
        ),
        Container(
          width: width,
          height: 240,
          color: Colors.transparent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        callNext(SalesbycardGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                        backgroundColor: greenF0CC,
                        title: 'Sales By Card',
                        paymentData: '170 AED',
                        countData: '20',
                        textColor: green7100,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        callNext(SalebyofflineGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                          backgroundColor: blueE0F4,
                          title: 'Sale By Offline Coupon',
                          paymentData: '170',
                          countData: '20',
                          textColor: blue51C2),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        callNext(SalesbycreditGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                          backgroundColor: blueF1F5,
                          title: 'Sales By Credit',
                          paymentData: '245',
                          countData: '30',
                          textColor: blueAFC2),
                    ),
                    InkWell(
                      onTap: () {
                        callNext(SalebyonlineGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                          backgroundColor: yellowFFC1,
                          title: 'Sale by Online coupon',
                          paymentData: '340',
                          countData: '40',
                          textColor: yellowB500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: width / 1,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(right: 10, left: 10),
                  height: 1,
                  color: greyB2B2,
                ),
              ),
              Text_Widget(
                text: 'Cash Payments',
                fontSize: font14,
                fontweight: wt600,
                color: black0000,
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  height: 1,
                  color: greyB2B2,
                ),
              ),
            ],
          ),
        ),
        //Cash Payments devider
        sizedBoxHT8,
        Container(
          width: width,
          height: 240,
          color: Colors.transparent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        callNext(SalesbycashGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                        backgroundColor: orangeE6D2,
                        title: 'Sales By Cash',
                        paymentData: '1,360',
                        countData: '160',
                        textColor: orange770A,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        callNext(CompanyadjustmentGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                          backgroundColor: Color(0xffACFF95),
                          title: 'Company Adjustment',
                          paymentData: '- 85 AED',
                          countData: '10',
                          textColor: Color(0xff2BC500)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        callNext(PenaltyGm(), context);
                      },
                      child: Container_Widget_For_SalesReport(
                          backgroundColor: Color(0xffFFCFCF),
                          title: 'Penalty',
                          paymentData: '+ 85 AED',
                          countData: '10',
                          textColor: Color(0xffFF0000)),
                    ),
                    Container(
                      height: height / 7,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xffDBF3FF),
                      ),
                      margin:
                          const EdgeInsets.only(left: 17, right: 17, top: 17),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: 'Total Cash Payable',
                              fontSize: font14,
                              fontweight: wt700,
                              color: Color(0xff545454),
                            ),
                            Text_Widget(
                              text: '2,000 AED ',
                              fontSize: font14,
                              fontweight: wt800,
                              color: Color(0xff2C3F9D),
                            ),
                          ],
                        ),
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
  );
}

Widget ReportListGeneral(BuildContext context, int index, List<String> name) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return SizedBox(
    height: height,
    child: ListView.builder(
      itemCount: name.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 23),
          height: 160,
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: CupertinoColors.inactiveGray.withOpacity(0.34))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                top: 3, bottom: 3, left: 5),
                            child: Text_Widget(
                              text: 'Residence Customer',
                              fontSize: font11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Image.asset('assets/icons/person2_Icon.png',
                            scale: 3.5),
                        sizedBoxWT8,
                        Text(
                          'Muhammed Irfan',
                          style: GoogleFonts.poppins(
                            fontWeight: wt500,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 19,
                          color: black0000,
                        ),
                        sizedBoxWT8,
                        Text_Widget(
                          text: '055 748 3347',
                          fontSize: font12,
                        )
                      ],
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Image(
                          image: AssetImage(
                            'assets/web/icons/idIcon.png',
                          ),
                          width: 20,
                        ),
                        sizedBoxWT8,
                        Text_Widget(
                          text: 'ID987654',
                          fontSize: font12,
                          fontweight: wt500,
                        )
                      ],
                    ),
                    sizedBoxHT8,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/bottleOutlined.png",
                            width: 9,
                          ),
                          sizedBoxWT15,
                          Text_Widget(
                            text: '2',
                            fontSize: font12,
                            fontweight: wt500,
                          ),
                          sizedBoxWT15,
                          Image.asset(
                            "assets/web/icons/book .png",
                            width: 15,
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text_Widget(
                            text: '5',
                            fontSize: font12,
                            fontweight: wt500,
                          ),
                          sizedBoxWT15,
                          Image.asset(
                            "assets/web/icons/bedList.png",
                            width: 15,
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text_Widget(
                            text: '306',
                            fontSize: font12,
                            fontweight: wt500,
                          ),
                          sizedBoxWT15,
                          Image.asset(
                            "assets/icons/location.png",
                            width: 15,
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text_Widget(
                            text: 'Ajman',
                            fontSize: font10,
                            fontweight: wt500,
                          ),
                          sizedBoxWT15,
                          Image.asset(
                            "assets/icons/routeIcon.png",
                            width: 15,
                          ),
                          SizedBox(
                            width: 4,
                          ),
                          Text_Widget(
                            text: '109',
                            fontSize: font12,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(width: 300,),
              Padding(
                padding: const EdgeInsets.only(top: 45),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.corporate_fare_outlined,
                          color: black0000,
                          size: 15,
                        ),
                        sizedBoxWT8,
                        Text_Widget(
                            text: 'Shadiya Buliding - 101 A', fontSize: font12),
                      ],
                    ),
                    sizedBoxHT15,
                    Row(
                      children: [
                        Image.asset(
                          "assets/web/icons/note.png",
                          width: 15,
                        ),
                        sizedBoxWT8,
                        Row(
                          children: [
                            Text_Widget(text: '2024125', fontSize: font12),
                            sizedBoxWT15,
                            Image.asset(
                              "assets/web/icons/call Exi.png",
                              width: 15,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text_Widget(
                              text: '6.5 AED',
                              fontSize: font12,
                              fontweight: wt500,
                            ),
                            sizedBoxWT15,
                            Image.asset(
                              "assets/icons/coupon.png",
                              width: 17,
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            Text_Widget(
                              text: name[index],
                              fontSize: font10,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    Text_Widget(
                      text: '12-08-2024   12:40 PM',
                      fontSize: font12,
                      fontweight: wt500,
                      color: Color(0xff545454),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    ),
  );
}

Widget CrediReportSalesGeneral(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Consumer<GeneralProvider>(builder: (context, genValue, child) {
    return Container(
      height: height,
      // width: width,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 40, top: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                          text: 'Creditors',
                          fontSize: genValue.currentItem == 'Creditors'
                              ? font22
                              : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          genValue.creditReportScreenTabString('Creditors');
                        },
                      ),
                      if (genValue.currentItem == 'Creditors')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 450,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                ),
                sizedBoxWT20,
                Expanded(
                  child: Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                          text: 'Settled',
                          fontweight: wt500,
                          fontSize: genValue.currentItem == 'Settled'
                              ? font22
                              : font14,
                        ),
                        onTap: () {
                          genValue.creditReportScreenTabString('Settled');
                        },
                      ),
                      if (genValue.currentItem == 'Settled')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 450,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // sizedBoxHT20,
          Expanded(
            child: genValue.currentItem == 'Creditors'
                ? Credlist_SalesExecutive(context)
                : genValue.currentItem == 'Settled'
                    ? SettledList_SalesExecutive(context)
                    : Center(child: Text("No data")),
          ),
        ],
      ),
    );
  });
}

Widget Credlist_SalesExecutive(
  BuildContext context,
) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Center(
        child: Container(
          height: height / 8.3,
          width: width / 1.01,
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 0.6,
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: '1,360 AED',
                fontSize: 26,
                fontweight: FontWeight.w800,
                color: Colors.blue.shade900,
              ),
              Text_Widget(
                text: 'Total Sales Amount',
                fontSize: 12,
                fontweight: FontWeight.w500,
                color: Colors.blue.shade900,
              ),
            ],
          ),
        ),
      ),
      sizedBoxHT10,
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          height: 400,
          child: ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 14),
                height: 160,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 3),
                                  child: Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: 'Residence Customer',
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Image.asset('assets/icons/person2_Icon.png',
                                  scale: 3.5),
                              sizedBoxWT8,
                              Text(
                                'Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                  fontWeight: wt500,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 19,
                                color: black0000,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                text: '055 748 3347',
                                fontSize: font12,
                              )
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 15,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                  text: 'Shadiya Buliding - 101 A',
                                  fontSize: font12),
                            ],
                          ),
                          sizedBoxHT8,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/icons/bottleOutlined.png",
                                  width: 9,
                                ),
                                sizedBoxWT15,
                                Text_Widget(
                                  text: '2',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                                sizedBoxWT15,
                                Image.asset(
                                  "assets/web/icons/book .png",
                                  width: 15,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text_Widget(
                                  text: '5',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                                sizedBoxWT15,
                                Image.asset(
                                  "assets/web/icons/bedList.png",
                                  width: 15,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text_Widget(
                                  text: '306',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(width: 300,),
                    Padding(
                      padding: const EdgeInsets.only(top: 45, right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: '13 AED',
                            fontSize: font12,
                            color: Colors.red,
                          ),
                          sizedBoxHT65,
                          Text_Widget(
                            text: '12-08-2024   12:40 PM',
                            fontSize: font12,
                            fontweight: wt500,
                            color: Color(0xff545454),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    ],
  );
}

Widget SettledList_SalesExecutive(
  BuildContext context,
) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Center(
        child: Container(
          height: height / 8.3,
          width: width / 1.02,
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 0.6,
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: '1,360 AED',
                fontSize: 26,
                fontweight: FontWeight.w800,
                color: Colors.blue.shade900,
              ),
              Text_Widget(
                text: 'Total Sales Amount',
                fontSize: 12,
                fontweight: FontWeight.w500,
                color: Colors.blue.shade900,
              ),
            ],
          ),
        ),
      ),
      sizedBoxHT10,
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          height: 400,
          child: ListView.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 14),
                height: 160,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 3),
                                  child: Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: 'Residence Customer',
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Image.asset('assets/icons/person2_Icon.png',
                                  scale: 3.5),
                              sizedBoxWT8,
                              Text(
                                'Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                  fontWeight: wt500,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 19,
                                color: black0000,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                text: '055 748 3347',
                                fontSize: font12,
                              )
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 15,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                  text: 'Shadiya Buliding - 101 A',
                                  fontSize: font12),
                            ],
                          ),
                          sizedBoxHT8,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/icons/bottleOutlined.png",
                                  width: 9,
                                ),
                                sizedBoxWT15,
                                Text_Widget(
                                  text: '2',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                                sizedBoxWT15,
                                Image.asset(
                                  "assets/web/icons/book .png",
                                  width: 15,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text_Widget(
                                  text: '5',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                                sizedBoxWT15,
                                Image.asset(
                                  "assets/web/icons/bedList.png",
                                  width: 15,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text_Widget(
                                  text: '306',
                                  fontSize: font12,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(width: 300,),
                    Padding(
                      padding: const EdgeInsets.only(top: 45, right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Settled ',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: font13),
                                ),
                                TextSpan(
                                  text: '   :15 AED',
                                  style: TextStyle(
                                      color: Colors.green, fontSize: font13),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: 'Credit     :20 AED',
                            fontSize: font12,
                            color: Colors.grey,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: 'Balance  :05 AED',
                            fontSize: font12,
                            color: Colors.grey,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: '12-08-2024   12:40 PM',
                            fontSize: font12,
                            fontweight: wt500,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    ],
  );
}

Widget ProductwiseReportGeneral(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Container(
    width: width,
    height: height,
    child: SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 80,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34),
                      width: 1)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("Five Gallon Bottle",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                              )),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Container(
                                height: 35,
                                width: 40,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.transparent,
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.10),
                                        width: 1),
                                    image: DecorationImage(
                                      image: AssetImage("assets/Bottle.png"),
                                      scale: 2,
                                    )),
                              ),
                              Text("Five Gallon Bottle",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Text("Quantity ",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                            )),
                        sizedBoxHT18,
                        Text("400",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Amount",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                            )),
                        sizedBoxHT18,
                        Text("4,000 AED",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 250,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34),
                      width: 1)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Pet Bottles",
                        style: GoogleFonts.inter(
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        )),

                    // Pet Bottles list Starting .......
                    sizedBoxHT12,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/web/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("200 ml x 1 Carton",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/web/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("330 ml x 24 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/web/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("500 ml x 24 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/web/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("1.5 Ltr x 12 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 290,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34),
                      width: 1)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Accessories",
                        style: GoogleFonts.inter(
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        )),

                    // Pet Bottles list Starting .......
                    sizedBoxHT12,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image:
                                    AssetImage("assets/hot&Cool Dispenser.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Hot & Cool Dispenser",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image:
                                    AssetImage("assets/miniwaterdispenser.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Mini Water Dispenser",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage("assets/manual pump.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Manual Pump",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage("assets/bottleRak.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Bottle Rank",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage("assets/Tissue.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Tissue 1*5 150 double ply",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
