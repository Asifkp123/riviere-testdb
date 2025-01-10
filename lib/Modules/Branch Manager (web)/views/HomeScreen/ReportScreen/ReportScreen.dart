import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/salesReport_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/serviceReport_BM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'complaintsReport_BM.dart';
import 'newCustomerReport_BM.dart';

class ReportScreen_BM extends StatelessWidget {
  const ReportScreen_BM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body:
      Container(
        margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
        padding:   EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteEBEB)),
        child: Consumer<MainProvider>(
            builder: (context,value,child) {
              return Column(
                children: [
                  ReportTabButton(),
                  sizedBoxHT35,


                  Expanded(
                    child: value.currentReportTab == 'Sales'
                        ? SalesReportBm()
                        :  value.currentReportTab == 'New Customers'
                        ? NewCustomerReportBm()
                        : value.currentReportTab == 'Service'
                        ? ServiceReportBm()
                        : ComplaintsReportBm(),
                  ),

                  sizedBoxHT16,


                ],
              );
            }
        ),
      )
      ,

    );
  }
}

class ReportTabButton extends StatelessWidget {
  ReportTabButton({
    Key? key,
  }) : super(key: key);

  final List<String> TabName = ['Sales', 'New Customers', 'Service','Complaints',];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
          children: TabName.map((category) {
            final isSelected = value.currentReportTab == category;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GestureDetector(
                onTap: () {
                  value.updateReportTab(category); // Dynamically update tab
                },
                child: Container(

                  padding: EdgeInsets.symmetric(
                      horizontal: 42, vertical: 11),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                    color: isSelected ? blue8ED0: Colors.white,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: category,
                      fontSize: 14,
                      fontweight: wt600,
                      color: isSelected ? whiteFFFF : black0000,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
