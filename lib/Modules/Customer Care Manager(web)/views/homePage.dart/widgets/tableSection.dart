import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/agent_overview_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/rowSection.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class TableSection extends StatelessWidget {
  TableSection({super.key});
  List<String> agentNames = [
    "Salman Faris",
    "Ahmad Nassir",
    "Yasmin Kareem",
    "Layla Hamdi",
    "Karim Saad",
    "Nadia Mansour",
    "Rana Fawzi",
    "Tarek Khalil",
    "Sara Hadi",
    "Ziad Rami",
    "Lina Samir"
  ];
  final List<String> labels = [
    'Tickets Raised',
    'Phone Orders',
    'Location Shifted',
    'On Vacation',
    'Split Account',
    'Other',
    'New Customer',
  ];

  final List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.pink,
    Colors.purple,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            sizedBoxHT10,
            Row(
              children: [
                Expanded(flex: 2, child: SizedBox()),
                Expanded(flex: 8, child: SizedBox()),
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "Total",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                    ),
                  ),
                ),
                sizedBoxWT15,
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "Resolved",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                    ),
                  ),
                ),
                sizedBoxWT15,
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "Pending",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 7,
            ),
            ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) => RowSection(
                      locationShiftedCount: 20,
                      newCustomerCount: 20,
                      onVacationCount: 20,
                      otherCount: 20,
                      phoneOrderCount: 20,
                      splitAccountCount: 20,
                      ticketRaisedCount: 20,
                      pendingCount: 140,
                      resolvedCount: 100,
                      totalCount: 100,
                      agentName: agentNames[index],
                    ),
                separatorBuilder: (context, index) => SizedBox(
                      height: 14,
                    ),
                itemCount: agentNames.length),
            SizedBox(
              height: 7,
            ),
            Row(
              children: [
                Expanded(flex: 2, child: SizedBox()),
                Expanded(
                  flex: 11,
                  child: Row(
                    children: labels.map((label) {
                      final index = labels.indexOf(label);
                      return Row(
                        children: [
                          CircleAvatar(
                            radius: 5,
                            backgroundColor: colors[index].withOpacity(0.2),
                            child: CircleAvatar(
                              radius: 2.5,
                              backgroundColor: colors[index],
                            ),
                          ),
                          SizedBox(
                            width: 7,
                          ),
                          Text(
                            label,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            width: 12,
                          ),
                        ],
                      );
                      // Container(
                      //   padding:
                      //       const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      //   decoration: BoxDecoration(
                      //     color: colors[index].withOpacity(0.2),
                      //     borderRadius: BorderRadius.circular(8),
                      //   ),
                      //   child: Text(
                      //     label,
                      //     style: TextStyle(
                      //       color: colors[index],
                      //       fontWeight: FontWeight.bold,
                      //     ),
                      //   ),
                      // );
                    }).toList(),
                  ),
                ),
              ],
            )
          ],
        ));
  }
}
