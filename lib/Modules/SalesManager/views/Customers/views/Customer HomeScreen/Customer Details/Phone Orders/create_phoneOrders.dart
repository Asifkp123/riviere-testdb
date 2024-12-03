import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';

class CreatePhoneOrders extends StatelessWidget {
  const CreatePhoneOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Phone Orders'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            sizedBoxHT10,
            Consumer<MainProvider>(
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
                            : 'Selected Date', fontSize: 14,fontweight: wt400,color: grey5454,),
                        const Icon(Icons.calendar_month_outlined,),
                      ],
                    ),
                  ),
                );
              }
            )
          ],
        ),
      ),
    );
  }
}
