import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/corporateCustomersScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/saleByOnlineCouponScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/salesByCardScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/salesByCashScreen%20copy.dart';

import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/dashBoardDatePicker.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import '../../coupon_book_for_executive.dart';

class ReportDashboard_Screen extends StatelessWidget {
  const ReportDashboard_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesExecutiveHomeScreenProvider>(context);

    value.datePickerDashBoardController.text =
        DateFormat('dd-MM-yyyy').format(value.selectedDate);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  width: width / 1.3,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: TextFormField(
                    keyboardType: const TextInputType.numberWithOptions(),
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        color: black0000,
                      ),
                    ),
                    controller: value.datePickerDashBoardController,
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: DateFormat('dd-MM-yyyy').format(DateTime.now()),
                      contentPadding: const EdgeInsets.only(left: 10),
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: IconButton(
                  color: black0000,
                  icon:
                      Icon(Icons.calendar_month_outlined, color: Colors.black),
                  onPressed: () {
                    value.toggleDashBoardContainerVisibility();
                  },
                ),
              ),
            ],
          ),
        ),
        sizedBoxHT5,
        if (value.isDashBoardContainerVisible) DashBoardContainerDatePicker(),
        sizedBoxHT5,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 7),
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: greenF1E9,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: 'Store Status : ',
                        fontSize: width * 0.035,
                      ),
                      Text_Widget(
                        text: 'Closed',
                        color: greenB315,
                        fontSize: width * 0.035,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: Container(
                  // padding: EdgeInsets.symmetric(horizontal: 7),
                  height: 30,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: greenF1E9,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: 'Account Status : ',
                        fontSize: width * 0.035,
                      ),
                      Text_Widget(
                        text: 'Closed',
                        fontSize: width * 0.035,
                        fontweight: wt600,
                        color: greenB315,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 100,
          width: width,
          margin: const EdgeInsets.only(top: 16, left: 15, right: 15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.3),
                  spreadRadius: 0.6,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ]),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: '1,360 AED',
                fontSize: font32,
                fontweight: wt800,
                color: blue3F9D,
              ),
              Text_Widget(
                text: 'Total Sales Amonut',
                fontSize: font14,
                fontweight: wt500,
                color: blue3F9D,
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => salesByCardScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: greenF0CC,
              title: 'Sales By Card',
              paymentData: '170 AED',
              countData: '20',
              textColor: green7100),
        ),
        // InkWell(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => salesByCreditScreen()),
        //     );
        //   },
        //   child: const Container_Widget(
        //       backgroundColor: blueF1F5,
        //       title: 'Sales By Credit',
        //       paymentData: '245',
        //       countData: '30',
        //       textColor: blueAFC2),
        // ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => saleByOfflineCouponScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: blueE0F4,
              title: 'Sale By Offline Coupon',
              paymentData: '170',
              countData: '20',
              textColor: blue51C2),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => saleByOnlineCouponScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: yellowFFC1,
              title: 'Sale by Online coupon',
              paymentData: '340',
              countData: '40',
              textColor: yellowB500),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => CorporateCustomersScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: violetCCF0,
              title: 'Corporate Customers',
              paymentData: '170 AED',
              countData: '20',
              textColor: violet2E9E),
        ),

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
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SalesByCashScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: orangeE6D2,
              title: 'Sales By Cash',
              paymentData: '1,360',
              countData: '160',
              textColor: orange770A),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const CouponBookForExecutive()),
            );
          },
          child: const Container_Widget(
              backgroundColor: violetC9F8,
              title: 'Coupon Book Sale',
              paymentData: '200 AED',
              countData: '3',
              textColor: violet13A2),
        ),
        Container(
          height: height / 18.3,
          width: width / 1.1,
          color: blueF3FF,
          margin: const EdgeInsets.all(17),
          child: Center(
            child: Text_Widget(
              text: 'Total Cash Payable 1.360 AED ',
              fontSize: font14,
              fontweight: wt700,
              color: blue3F9D,
            ),
          ),
        ),
        const SizedBox(
          height: 22,
        ),
      ],
    );
  }
}
