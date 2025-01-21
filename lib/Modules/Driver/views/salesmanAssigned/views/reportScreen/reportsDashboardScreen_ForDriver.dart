import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/companyAdjustment.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/penaltyScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/saleByOfflineCouponScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/saleByOnlineCouponScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCardScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCashScreen.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/widgets/salesByCreditScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/companyAdjustment.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class ReportDashboardScreenForDriver extends StatelessWidget {
  const ReportDashboardScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    datePickerController.text = DateFormat('dd-MM-yyyy').format(DateTime.now());

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime(2100),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: height / 18.7,
              width: width / 1.3,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: TextField(
                keyboardType: const TextInputType.numberWithOptions(),
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: font14,
                    color: black0000,
                  ),
                ),
                controller: datePickerController,
                //readOnly: true,
                decoration: const InputDecoration(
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: height / 28.1,
              width: width / 2.29,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: greenF1E9,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(text: 'Store Status : ', fontSize: font14),
                  Text_Widget(
                    text: 'Closed',
                    fontSize: font14,
                    fontweight: wt600,
                    color: greenB315,
                  ),
                ],
              ),
            ),
            Container(
              height: height / 28.1,
              width: width / 2.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: greenF1E9,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(text: 'Account Status : ', fontSize: font14),
                  Text_Widget(
                    text: 'Closed',
                    fontSize: font14,
                    fontweight: wt600,
                    color: greenB315,
                  ),
                ],
              ),
            ),
          ],
        ),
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
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => salesByCreditScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: blueF1F5,
              title: 'Sales By Credit',
              paymentData: '245',
              countData: '30',
              textColor: blueAFC2),
        ),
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
              title: 'Sale by Digital coupon',
              paymentData: '340',
              countData: '40',
              textColor: yellowB500),
        ),
        const SizedBox(
          height: 16,
        ),
        SizedBox(
          width: width / 1.11,
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                  builder: (context) => ShortageCompansationScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: redFCFCF,
              title: 'Shortage Compansation',
              paymentData: '+85 AED',
              countData: '10',
              textColor: redF0000),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ClearanceScreen()),
            );
          },
          child: const Container_Widget(
              backgroundColor: greenFF95,
              title: 'Clearance',
              paymentData: '-85 AED',
              countData: '10',
              textColor: greenC500),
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
