import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class DashBoardTabScreenGM extends StatelessWidget {
  const DashBoardTabScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MainProvider>(
        builder: (context,value,child) {
          return Container(
            child: Column(
              children: [
                AccountTabButton(),
                sizedBoxHT35,
                // Expanded(
                //   child: value.currentReportTab == 'All'
                //       ? SalesReportGM()
                //       : value.currentReportTab == 'Abu Dhabi'
                //       ? NewCustomerReportGM()
                //       : value.currentReportTab == 'Dubai'
                //       ? ServiceReportGM()
                //       : ComplaintsReportGM(),
                // ),
                sizedBoxHT16,

              ],
            ),
          );
        }
      ),
    );
  }
}

class AccountTabButton extends StatelessWidget {
  AccountTabButton({
    Key? key,
  }) : super(key: key);

  final List<String> TabName = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
          children: TabName.map((category) {
            final isSelected = value.currentAccountTab == category;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: GestureDetector(
                  onTap: () {
                    value.updateAccountTab(category); // Dynamically update tab
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 42, vertical: 11),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color.fromRGBO(155, 155, 155, 1), ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                      color: isSelected ? blue3F9D : Colors.white,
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
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
