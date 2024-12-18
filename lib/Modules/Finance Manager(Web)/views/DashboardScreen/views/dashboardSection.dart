import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/dashboard.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Dashboardsection extends StatelessWidget {
  const Dashboardsection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            FilterButtons(),
            SizedBox(height: 16),

            // Sale Amount Cards
            SaleAmountCards(),

            SizedBox(height: 16),

            // Grid of Stat Cards
            StatsGrid(),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: grey5454,
                  ),
                ),
                Text_Widget(
                  text: '  Allocated Coupon Book  ',
                  fontSize: 13,
                  fontweight: wt600,
                ),
                Expanded(
                  child: const Divider(
                    height: 1,
                    color: grey5454,
                  ),
                )
              ],
            ),
            SizedBox(height: 16),
            CouponCardSection()
          ],
        ),
      ),
    );
  }
}
