import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class PhoneOrderScreen extends StatelessWidget {
  const PhoneOrderScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Customerdetailscreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedfromDateforPhoneOrder,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null &&
        picked != dateProvider.selectedfromDateforPhoneOrder) {
      dateProvider
          .fromDateforPhoneOrder(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Customerdetailscreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateforPhoneOrder,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateforPhoneOrder) {
      dateProvider.toDateforPhoneOrder(picked); // Update the date via provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Customerdetailscreencontroller>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Phone Orders',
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
                          const Icon(
                            Icons.calendar_month,
                            color: grey5454,
                          ),
                          const SizedBox(width: 8),
                          homeProvider.selectedfromDateforPhoneOrder != null
                              ? Text(DateFormat('dd/MM/yyyy').format(
                                  homeProvider.selectedfromDateforPhoneOrder!))
                              : Text("From Date"),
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
                          const Icon(
                            Icons.calendar_month,
                            color: grey5454,
                          ),
                          const SizedBox(width: 8),
                          homeProvider.selectedToDateforPhoneOrder != null
                              ? Text(DateFormat('dd/MM/yyyy').format(
                                  homeProvider.selectedToDateforPhoneOrder!))
                              : Text("To Date"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ListView.builder(
              itemCount: 6,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              border: Border.all(color: grey),
                              color: whiteFFFF,
                              shape: BoxShape.circle),
                          // backgroundColor: whiteFFFF,
                          // backgroundImage:
                          //     AssetImage('assets/bottleFilled_Img.png'),

                          // radius: 12,
                          child: Image.asset('assets/bottleFilled_Img.png',
                              scale: 4.5),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: '2 Five Gallon Bottle',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Row(
                              children: [
                                Text_Widget(
                                  text: '06-07-2024',
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: grey5454,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: '04:37 PM',
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: grey5454,
                                ),
                              ],
                            )
                          ],
                        ),
                        Text_Widget(
                          text: '13 AED',
                          fontSize: font14,
                          fontweight: wt600,
                          color: blue3F9D,
                        )
                      ],
                    ));
              }),
        ],
      ),
    );
  }
}
