import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/settledScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'creditorsScreen.dart';

class salesReport_creditReportScreen extends StatelessWidget {
  const salesReport_creditReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        SearchBar_Widget(
          length: width / 1.1,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: const EdgeInsets.only(
                  left: 4,
                ),
                height: height / 17.5,
                width: width / 2.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: LeftCalendarTextfield_Widget(
                  label: 'From Date',
                  iconColor: black0000,
                ),
              ),
              Container(
                padding: const EdgeInsets.only(
                  left: 4,
                ),
                height: height / 17.5,
                width: width / 2.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: LeftCalendarTextfield_Widget(
                  label: 'To Date',
                  iconColor: black0000,
                ),
              ),
            ],
          ),
        ),
        Consumer<MainProvider>(builder: (context, value, child) {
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
                        value.updateString('Creditors');
                      },
                    ),
                    if (value.currentItem == 'Creditors')
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        height: 3,
                        width: 90,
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
                        value.updateString('Settled');
                      },
                    ),
                    if (value.currentItem == 'Settled')
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        height: 3,
                        width: 110,
                        color: blue8ED0,
                      ),
                  ],
                ),
              ],
            ),
          );
        }),
        sizedBoxHT20,
        Consumer<MainProvider>(builder: (context, value, child) {
          return value.currentItem == 'Creditors'
              ? CreditorsScreen()
              : SettledScreen();
        }),
      ],
    );
  }
}
