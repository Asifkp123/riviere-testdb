import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class CustomerDetailsActivity extends StatelessWidget {
  const CustomerDetailsActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Appbar_Widget(title: "Activity",fontSize: 16,fontWeight: FontWeight.w500,),
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            sizedBoxHT10,
            Consumer<MainProvider>(
              builder: (context,value,child) {
                return Row(
                  children: [

                      Expanded(child: GestureDetector(
                        onTap: (){
                          value.pickDate(context, true);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:  value.FfromDateCustomer != null
                                  ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                  : 'From Date', fontSize: 14,fontweight: wt400,color: grey5454,),
                              const Icon(Icons.calendar_month_outlined,),
                            ],
                          ),
                        ),
                      )),

                    sizedBoxWT10,

                    Expanded(child: InkWell(
                      onTap: (){
                        value.pickDate(context, false);
                        },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text:  value.toDateCustomer != null
                                ? "${value.toDateCustomer!.day}/${value.toDateCustomer!.month}/${value.toDateCustomer!.year}"
                                : 'To Date', fontSize: 14,fontweight: wt400,color: grey5454,),
                            const Icon(Icons.calendar_month_outlined,),
                          ],
                        ),
                      ),
                    ))
                  ],
                );
              }
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Dissatisfied with delivery time\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Gated community / Building with no access\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Natural disaster or sever weather condition\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Dissatisfied with delivery time\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Gated community / Building with no access\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Natural disaster or sever weather condition\n',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                    WidgetSpan(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '01-07-2024  04:37 PM',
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
            )

          ],
        ),
      ),
    );
  }
}
