import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/creditorsScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/settledScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class settlementReports_CreditForReportScreen extends StatelessWidget {
  settlementReports_CreditForReportScreen({super.key});
  // Function to select "From Date"
  Future<void> _selectFromDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dateProvider.salesReportFromDate(picked);
    }
  }

  List<dynamic> AED = [
    "180 AED",
    "200 AED",
    "220 AED",
    "240 AED",
    "260 AED",
  ];
  // Function to select "To Date"
  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dateProvider.salesReportToDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmanController_SalesManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SearchBar_Widget(
              length: width / 1.25,
              label: "Search",
            ),
            Filter_Widget(onPressed: () {})
          ],
        ),
        sizedBoxHT10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              onTap: () => _selectFromDate(context),
              child: Container(
                padding: const EdgeInsets.only(left: 12, top: 4),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: grey5454,
                    ),
                    sizedBoxWT10,
                    homeProvider.selectedSalesReportFromDate != null
                        ? Text(DateFormat('dd-MM-yyyy')
                            .format(homeProvider.selectedSalesReportFromDate!))
                        : const Text("From Date"),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () => _selectToDate(context),
              child: Container(
                padding: const EdgeInsets.only(left: 12, top: 4),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: grey5454,
                    ),
                    sizedBoxWT10,
                    homeProvider.selectedSalesReportToDate != null
                        ? Text(DateFormat('dd-MM-yyyy')
                            .format(homeProvider.selectedSalesReportToDate!))
                        : const Text("To Date"),
                  ],
                ),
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
                text: '160 AED',
                fontSize: font32,
                fontweight: wt800,
                color: blue3F9D,
              ),
              Text_Widget(
                text: 'Credits',
                fontSize: font14,
                fontweight: wt500,
                color: blue3F9D,
              ),
            ],
          ),
        ),
        ListView.builder(
          itemCount: 5,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              height: height / 9,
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
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Amount Paid",
                        fontSize: font14,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                      Text_Widget(
                        text: "-20 AED",
                        fontSize: font14,
                        fontweight: wt600,
                        color: greenC759,
                      )
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Credit Amount",
                        fontSize: font14,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      Text_Widget(
                        text: AED[index],
                        fontSize: font14,
                        fontweight: wt400,
                        color: black1111,
                      )
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text_Widget(
                        text: "12-08-2024   12:40 PM",
                        fontSize: font10,
                        fontweight: wt500,
                        color: grey8585,
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
