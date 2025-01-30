import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/SE_CorporateCustomerScreen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/SE_SalesByOnlineCouponScreen.dart';

import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'SE_CouponBookForExecutive.dart';
import 'SE_SalesByCashScreen.dart';
import 'SE_SalesByOffilineCouponScreen.dart';
import 'SE_salesByCardScreen.dart';

class ReportDashboard_ScreenForTab extends StatelessWidget {
  const ReportDashboard_ScreenForTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    TextEditingController datePickerController = TextEditingController();

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime.now(),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    return Column(
      children: [
        ///calender
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: height / 18.7,
              width: width / 1.3,
              padding: const EdgeInsets.only(
                left: 12,
              ),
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
                controller: datePickerController,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: DateFormat('dd-MM-yyyy').format(DateTime.now()),
                  contentPadding: const EdgeInsets.only(bottom: 10),
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                ),
              ),
            ),
            Container(
              height: height / 18.7,
              width: width / 7.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: IconButton(
                color: black0000,
                icon: const Icon(
                  Icons.calendar_month_outlined,
                ),
                onPressed: () {
                  onTapFunction(context);
                },
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        ///store status,account status
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //   children: [
        //     Container(
        //       height: height / 28.1,
        //       width: width / 2.29,
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(14),
        //         color: greenF1E9,
        //       ),
        //       child: Row(
        //         mainAxisAlignment: MainAxisAlignment.center,
        //         children: [
        //           Text_Widget(text: 'Store Status : ', fontSize: font14),
        //           Text_Widget(
        //             text: 'Closed',
        //             color: greenB315,
        //             fontSize: font14,
        //             fontweight: wt600,
        //           ),
        //         ],
        //       ),
        //     ),
        //     Container(
        //       height: height / 28.1,
        //       width: width / 2.1,
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(14),
        //         color: greenF1E9,
        //       ),
        //       child: Row(
        //         mainAxisAlignment: MainAxisAlignment.center,
        //         children: [
        //           Text_Widget(text: 'Account Status : ', fontSize: font14),
        //           Text_Widget(
        //             text: 'Closed',
        //             fontSize: font14,
        //             fontweight: wt600,
        //             color: greenB315,
        //           ),
        //         ],
        //       ),
        //     ),
        //   ],
        // ),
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
        ///total sales amount
        Container(
          height: height / 8.3,
          width: width / 1.1,
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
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
                text: 'Total Sales Amount',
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
              MaterialPageRoute(builder: (context) => SE_SalesByCardScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: greenF0CC,
              title: 'Sales By Card',
              paymentData: '170 AED',
              countData: '20',
              textColor: green7100),
        ),

        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => SE_SalesByOfflineCouponScreen()),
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
                  builder: (context) => SE_SalesByOnlineCouponScreen()),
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
                  builder: (context) => SE_CorporateCustomerScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: violetCCF0,
              title: 'Corporate Customers',
              paymentData: '170',
              countData: '20',
              textColor: violet2E9E),
        ),
        sizedBoxHT10,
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
              MaterialPageRoute(builder: (context) => SE_SalesByCashScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: orangeE6D2,
              title: 'Sales By Cash',
              paymentData: '1,360 AED',
              countData: '160',
              textColor: orange770A),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>  SE_CouponBookForExecutive()),
            );
          },
          child: const Container_Widget(
              backgroundColor: violetC9F8,
              title: 'Coupon Book Sale',
              paymentData: '200 AED',
              countData: '3',
              textColor: violet13A2),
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
        // InkWell(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(
        //           builder: (context) => Shortagecompensationscreen()),
        //     );
        //   },
        //   child: const Container_Widget(
        //       backgroundColor: Color.fromRGBO(255, 207, 207, 1),
        //       title: 'Shortage Compensation',
        //       paymentData: '170 AED',
        //       countData: '20',
        //       textColor: red70000),
        // ),
        // InkWell(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => ClearenceScreen()),
        //     );
        //   },
        //   child: const Container_Widget(
        //       backgroundColor: Color.fromRGBO(172, 255, 149, 1),
        //       title: 'Clearance',
        //       paymentData: '170 AED',
        //       countData: '20',
        //       textColor: greenC500),
        // ),
        Container(
          height: height / 18.3,
          width: width / 1.1,
          color: blueF3FF,
          margin: const EdgeInsets.all(17),
          child: Center(
            child: Text_Widget(
              text: 'Total Cash Payable 1,360 AED ',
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
