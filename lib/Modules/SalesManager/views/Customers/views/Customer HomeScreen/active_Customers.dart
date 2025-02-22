import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/active_CustomerDeatails.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';

Widget activeCustomers(BuildContext context) {
  return Column(
    children: [
      InkWell(
        onTap: () {
          callNext(ActiveCustomerDetails(), context);
        },
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 8,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                  child: CustomerCardWidget(showContactButtons:false),
                )

              ),
            );
          },
        ),
      )
    ],
  );
}
