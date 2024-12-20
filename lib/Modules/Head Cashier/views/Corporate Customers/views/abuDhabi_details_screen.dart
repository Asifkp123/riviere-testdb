import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';

Widget buildAbuDhabi(BuildContext context) {
  final provider = Provider.of<HeadCashierDashboardScreenController>(context);
  List<String> name = [
    'Tech Innovations Inc.',
    'Future Solutions LLC',
    'Global Dynamics Corp.'
  ];
  return Column(
    children: [
      sizedBoxHT20,
      InkWell(
        onTap: () {
          provider.showCorporateCustomer2Screen();
        },
        child: ListView.builder(
          itemCount: name.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x19000000),
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 8),
                      blurRadius: 16,
                      spreadRadius: -1,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/user 2.png',
                      scale: 2,
                    ),
                    sizedBoxWT10,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: name[index],
                          fontSize: 14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        Text_Widget(
                          text: '+0548392361',
                          fontSize: 14,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text_Widget(
                          text: '1600.00 AED',
                          fontSize: 14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        Text_Widget(
                          text: '5 Bottles',
                          fontSize: 14,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text: 'Due on 12/05/2024',
                          fontSize: 14,
                          fontweight: wt400,
                          color: red30000,
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      )
    ],
  );
}
