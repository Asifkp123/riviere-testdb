import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/saleAmountCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/tabFilterButton.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Dashboardsection extends StatelessWidget {
  const Dashboardsection({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<DashboardScreenController>(context);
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilterButtons(),
                InkWell(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: dateProvider.selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null) {
                      dateProvider.updateDate(pickedDate);
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey, width: 1),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            dateProvider.selectedDate == DateTime.now()
                                ? "Today"
                                : "${dateProvider.selectedDate.toLocal()}"
                                    .split(' ')[0],
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(width: 4),
                          Container(
                            height: 20,
                            width: 2,
                            color: grey,
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.calendar_month,
                            size: 18,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
