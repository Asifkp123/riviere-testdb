import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/settledScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'creditorsScreen.dart';

class CreditReportScreenForSalesMan extends StatelessWidget {
  const CreditReportScreenForSalesMan({super.key});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedfromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(9999),
    );
    if (picked != null && picked != dateProvider.selectedfromDate) {
      dateProvider.fromDate(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(9999),
    );
    if (picked != null && picked != dateProvider.selectedToDate) {
      dateProvider.toDate(picked); // Update the date via provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Column(
        children: [
          SearchBar_Widget(
            length: width / 1.1,
            label: 'Search',
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // const SizedBox(width: 8),
                          homeProvider.selectedfromDate != null
                              ? Text(DateFormat('dd/MM/yyyy')
                                  .format(homeProvider.selectedfromDate!))
                              : Text("From Date"),
                          Icon(
                            Icons.calendar_month,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: InkWell(
                    onTap: () => _selectToDate(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // const SizedBox(width: 8),
                          homeProvider.selectedToDate != null
                              ? Text(DateFormat('dd/MM/yyyy')
                                  .format(homeProvider.selectedToDate!))
                              : Text("To Date"),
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
          Consumer<SaleReportScreenProvider>(builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 40, top: 16),
              child: Row(
                children: [
                  Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                          text: 'Creditors',
                          fontSize:
                              value.currentItem == 'Creditors' ? font22 : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          value.creditReportScreenTabString('Creditors');
                        },
                      ),
                      if (value.currentItem == 'Creditors')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 99,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                  sizedBoxWT20,
                  Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                            text: 'Settled',
                            fontweight: wt500,
                            fontSize:
                                value.currentItem == 'Settled' ? font22 : font14),
                        onTap: () {
                          value.creditReportScreenTabString('Settled');
                        },
                      ),
                      if (value.currentItem == 'Settled')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 85,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                ],
              ),
            );
          }),
          sizedBoxHT20,
          Consumer<SaleReportScreenProvider>(builder: (context, value, child) {
            return value.currentItem == 'Creditors'
                ? const CreditorsScreen()
                : const SettledScreen();
          }),
        ],
      ),
    );
  }
}
