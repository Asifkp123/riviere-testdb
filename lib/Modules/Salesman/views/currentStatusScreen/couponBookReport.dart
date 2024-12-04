import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
class CouponBookReport extends StatelessWidget {
  const CouponBookReport({super.key});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Coupon Book Report',
        fontSize: font15,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
              Row(
                children: [
                  const Expanded(child: DropDownButton_Widget(
                    showPrefixIcon: true,
                      items: ['All','Coupon 1','Coupon 2'],
                    label: 'All',
                  )),
                  sizedBoxWT10,
                  Expanded(child: Consumer<MainProvider>(
                    builder: (context,value,child) {
                      return GestureDetector(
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
                              Text_Widget(text:  value.fromDateCustomer != null
                                  ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                  : 'From Date', fontSize: 14,fontweight: wt400,color: grey5454,),
                              const Icon(Icons.calendar_month_outlined,),
                            ],
                          ),
                        ),
                      );
                    }
                  )),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
