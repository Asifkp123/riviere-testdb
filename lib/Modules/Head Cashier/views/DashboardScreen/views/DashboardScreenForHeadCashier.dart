import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/HeadCashierMainProvider.dart';

class DashboardScreenForHeadCashier extends StatelessWidget {
  String adminRegionId;
   DashboardScreenForHeadCashier({super.key,required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    final dateProvider =
        Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Container(
      height: double.infinity,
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
          mainAxisSize: MainAxisSize.max,
          children: [
            Consumer<HeadCashierMainProvider>(
              builder: (context25,cashierMainPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: StatusCard(title: 'Total Routes', count: cashierMainPro.totalStaffCount)),
                    sizedBoxWT15,
                    Expanded(child: StatusCard(title: 'Completed', count: cashierMainPro.totalCompletedStaffCount)),
                    sizedBoxWT15,
                    Expanded(
                      child: StatusCard(
                        title: 'Pending Routs',
                        count: (cashierMainPro.totalStaffCount-cashierMainPro.totalCompletedStaffCount),
                        textColor: red30000,
                      ),
                    ),
                  ],
                );
              }
            ),
            SizedBox(height: 16),

            const Divider(
              height: 5,
              thickness: 5,
              color: greyF3F3,
            ),

            SizedBox(height: 16),
            StatsGridForHeadCashier(adminRegionId:adminRegionId,),
            SizedBox(height: 16),
            // Row(
            //   children: [
            //     Expanded(
            //       child: Divider(
            //         color: grey5454,
            //       ),
            //     ),
            //     Text_Widget(
            //       text: '  Allocated Coupon Book  ',
            //       fontSize: 13,
            //       fontweight: wt600,
            //     ),
            //     Expanded(
            //       child: const Divider(
            //         height: 1,
            //         color: grey5454,
            //       ),
            //     )
            //   ],
            // ),
            // SizedBox(height: 16),
            // CouponCardSectionForHeadCashier()
          ],
        ),
      ),
    );
  }
}
