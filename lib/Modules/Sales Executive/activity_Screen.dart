import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<CustomerdetailscreenProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedfromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedfromDate) {
      dateProvider.fromDate(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<CustomerdetailscreenProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDate) {
      dateProvider.toDate(picked); // Update the date via provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<CustomerdetailscreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> activityText = [
      "Dissatisfied with delivery time",
      "Gated community / Building with no access",
      "Dissatisfied with delivery time",
      "Natural disaster or sever weather condition",
      "Gated community / Building with no access"
    ];
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Activity',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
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
                          homeProvider.selectedfromDate != null
                              ? Text(DateFormat('dd/MM/yyyy')
                                  .format(homeProvider.selectedfromDate!))
                              : Text("From Date"),
                          const SizedBox(width: 8),
                          const Icon(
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
                          homeProvider.selectedToDate != null
                              ? Text(DateFormat('dd/MM/yyyy')
                                  .format(homeProvider.selectedToDate!))
                              : Text("To Date"),
                          const SizedBox(width: 8),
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
          ListView.builder(
              itemCount: activityText.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 17),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: activityText[index],
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                      Row(
                        children: [
                          Text_Widget(
                            text: '06-07-2024',
                            fontSize: font12,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: '04:37 PM',
                            fontSize: font12,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
        ],
      ),
    );
  }
}
