import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/companyadjustment_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/penalty_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/salebycredit_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/salebyoffline_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/salebyonline_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/salesbycard_BM.dart';
import '../../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/salesbycash_BM.dart';
import '../../../../../General Manager(Web)/Views/Sales/SalesReportTab/salesbycredit_GM.dart';
import 'ContainerWidgetSalesExicutiveGM.dart';


Widget DashboardListFor_SalesExicutive_gm(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Column(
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
                    onTap: (){
                      callNext(SalesbycardBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: greenF0CC,
                      title: 'Sales By Card',
                      paymentData: '170 AED',
                      countData: '20',
                      textColor: green7100,
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      callNext(SalebyofflineBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: blueE0F4,
                      title: 'Sale By Offline Coupon',
                      paymentData: '170',
                      countData: '20',
                      textColor: blue51C2,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  InkWell(
                    onTap: (){
                      callNext(SalebycreditBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: blueF1F5,
                      title: 'Sales By Credit',
                      paymentData: '245',
                      countData: '30',
                      textColor: blueAFC2,
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      callNext(SalebyonlineBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: yellowFFC1,
                      title: 'Sale by Online coupon',
                      paymentData: '340',
                      countData: '40',
                      textColor: yellowB500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      sizedBoxHT20,
      SizedBox(
        width: width / 1.11,
        child: Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(right: 10),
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
                margin: const EdgeInsets.only(left: 10),
                height: 1,
                color: greyB2B2,
              ),
            ),
          ],
        ),
      ),
      //Cash Payments Divider
      sizedBoxHT10,
      Container(
        width: width,
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  InkWell(
                    onTap: (){
                      callNext(SalesbycashBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: orangeE6D2,
                      title: 'Sales By Cash',
                      paymentData: '1,360',
                      countData: '160',
                      textColor: orange770A,
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      callNext(CompanyadjustmentBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: Color(0xffACFF95),
                      title: 'Company Adjustment',
                      paymentData: '- 85 AED',
                      countData: '10',
                      textColor: Color(0xff2BC500),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  InkWell(
                    onTap: (){
                      callNext(PenaltyBm(), context);
                    },
                    child: Container_Widget_SalesExicutive_gm(
                      backgroundColor: Color(0xffFFCFCF),
                      title: 'Penalty',
                      paymentData: '+ 85 AED',
                      countData: '10',
                      textColor: Color(0xffFF0000),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 13.0,top: 15,right: 15),
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xffDBF3FF),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min, // Avoid unnecessary stretching
                          children: [
                            Text_Widget(
                              text: 'Total Cash Payable',
                              fontSize: font14,
                              fontweight: wt700,
                              color: Color(0xff545454),
                            ),
                            SizedBox(height: 8), // Add spacing between text widgets
                            Text_Widget(
                              text: '2,000 AED',
                              fontSize: font14,
                              fontweight: wt800,
                              color: Color(0xff2C3F9D),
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
      ),
      sizedBoxHT10,
    ],
  );
}
