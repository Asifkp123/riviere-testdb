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
                  child: CustomerCardWidget(showContactButtons:true),
                )
            // Padding(
            //       padding:
            //           const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            //       child:
                  // Column(
                  //   children: [
                  //     Row(
                  //       children: [
                  //         Image.asset(
                  //           "assets/images/user 2.png",
                  //           width: 28.5,
                  //           height: 28.5,
                  //         ),
                  //         sizedBoxWT5,
                  //         Column(
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           children: [
                  //             Text_Widget(
                  //               text: 'Muhammed Al Waris P Khamarudheen',
                  //               fontSize: 14,
                  //               fontweight: wt600,
                  //             ),
                  //             Text_Widget(
                  //               text: '+0548392361',
                  //               fontSize: 14,
                  //               fontweight: wt400,
                  //             ),
                  //             Text_Widget(
                  //               text: 'J14602',
                  //               fontSize: 14,
                  //               fontweight: wt400,
                  //             )
                  //           ],
                  //         ),
                  //       ],
                  //     ),
                  //     sizedBoxHT5,
                  //     Row(
                  //       children: [
                  //         const Icon(
                  //           Icons.corporate_fare_outlined,
                  //           color: black0000,
                  //           size: 18,
                  //         ),
                  //         sizedBoxWT5,
                  //         Text_Widget(
                  //           text: 'Shadiya Buliding - 101 A',
                  //           fontSize: 14,
                  //           fontweight: wt400,
                  //         )
                  //       ],
                  //     ),
                  //     sizedBoxHT10,
                  //     Row(
                  //       children: [
                  //         Image.asset(
                  //           'assets/images/Frame 15893.png',
                  //           scale: 4,
                  //         ),
                  //         sizedBoxWT3,
                  //         Text_Widget(
                  //           text: '109',
                  //           fontSize: 14,
                  //           fontweight: wt400,
                  //         ),
                  //         sizedBoxWT10,
                  //         Image.asset(
                  //           "assets/icons/Frame 15909.png",
                  //           scale: 4,
                  //         ),
                  //         sizedBoxWT3,
                  //         Text_Widget(
                  //           text: '5',
                  //           fontSize: 14,
                  //           fontweight: wt400,
                  //         ),
                  //         sizedBoxWT10,
                  //         Image.asset(
                  //           "assets/images/bed.png",
                  //           scale: 4,
                  //         ),
                  //         sizedBoxWT3,
                  //         Text_Widget(
                  //           text: '306',
                  //           fontSize: 14,
                  //           fontweight: wt400,
                  //         ),
                  //         const Spacer(),
                  //         Row(
                  //           children: [
                  //             Image.asset(
                  //               'assets/mapButton.png',
                  //               scale: 3,
                  //             ),
                  //             sizedBoxWT5,
                  //             Image.asset(
                  //               'assets/whatsAppButton.png',
                  //               scale: 3,
                  //             ),
                  //             sizedBoxWT5,
                  //             Image.asset(
                  //               'assets/callButton.png',
                  //               scale: 3,
                  //             ),
                  //           ],
                  //         ),
                  //       ],
                  //     ),
                  //   ],
                  // ),
                // ),
              ),
            );
          },
        ),
      )
    ],
  );
}
