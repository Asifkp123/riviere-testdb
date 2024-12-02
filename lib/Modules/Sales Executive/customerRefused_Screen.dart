import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/customerRefucedcard.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';

import '../../Constants/myColors.dart';
import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
import 'customerDetails_Screen.dart';

class CustomerRefused_Screen extends StatelessWidget {
  const CustomerRefused_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 17.5,
                  width: width / 2.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: CalendarTextfield_Widget(
                    label: 'From Date',
                    iconColor: black0000,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 17.5,
                  width: width / 2.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: CalendarTextfield_WidgetToDate(
                    label: 'To Date',
                    iconColor: black0000,
                  ),
                )
              ],
            ),
          ),
          ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: 3,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CustomerDetailsScreen()),
                      );
                    },
                    child: Customerrefucedcard());
              }),
        ],
      ),
    );
  }
}
