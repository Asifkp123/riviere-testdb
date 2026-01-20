import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Providers/MainProvider.dart';
import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';

class CustomerDetailsSales extends StatelessWidget {
  const CustomerDetailsSales({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Appbar_Widget(
        title: "Sales",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      backgroundColor: whiteF4F4,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, value, child) {
                return Row(
                  children: [
                    Expanded(
                        child: GestureDetector(
                      onTap: () {
                        value.pickDate(context, true);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: value.fromDateCustomer != null
                                  ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                  : 'From Date',
                              fontSize: 14,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                            ),
                          ],
                        ),
                      ),
                    )),
                    sizedBoxWT10,
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        value.pickDate(context, false);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: value.toDateCustomer != null
                                  ? "${value.toDateCustomer!.day}/${value.toDateCustomer!.month}/${value.toDateCustomer!.year}"
                                  : 'To Date',
                              fontSize: 14,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                            ),
                          ],
                        ),
                      ),
                    ))
                  ],
                );
              }),
              sizedBoxHT10,
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color:
                                        const Color(0xFFD7D7D7), // Border color
                                    width: 0.3, // Border width
                                  )),
                              child: Image.asset(
                                'assets/Bottle.png',
                                fit: BoxFit.fill,
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '12 Five Gallon Bottle\n',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: wt500,
                                      color: black0000,
                                    ),
                                  ),
                                  WidgetSpan(
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 5.0),
                                      child: Text(
                                        '06-07-2024  04:37 PM',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt400,
                                          color: grey5454,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Text_Widget(
                              text: '139 AED',
                              fontSize: 14,
                              fontweight: wt600,
                              color: blue3F9D,
                            )
                          ],
                        )),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
