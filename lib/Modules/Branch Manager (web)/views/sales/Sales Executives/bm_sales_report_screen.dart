import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Sales Executive/views/salesReportScreen/reportDashboard_Screen.dart';

class BMExcectiveSalesReportScreen extends StatelessWidget {
  final String userId, regionId, fromWhere;

  const BMExcectiveSalesReportScreen({
    super.key,
    required this.userId,
    required this.regionId,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    // Only render for web screens (width > 800)
    if (screen.width <= 800) {
      return const SizedBox.shrink();
    }

    final double maxScreenWidth = screen.width * 0.9;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: fromWhere == "SALES_MANAGER"
          ? Appbar_Widget(title: "Reports", fontSize: 16, fontWeight: wt600)
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxScreenWidth,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screen.width * 0.2,
                vertical: 16,
              ),
              child: Column(
                children: [
                  Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(onPressed: (){
                            finish(context);
                          }, icon: Icon(Icons.arrow_back_ios,color: Colors.black,)),
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Dashboard',
                              fontweight: wt400,
                              height: 45,
                              backgroundColor: value.currentItem == 'Dashboard'
                                  ? blue3F9D
                                  : whiteFFFF,
                              textColor: value.currentItem == 'Dashboard'
                                  ? whiteFFFF
                                  : grey5454,
                              onPressed: () {
                                value.updateString('Dashboard');
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Consumer<SalesExecutiveProvider>(
                            builder: (context, saleExPro, _) {
                              return Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Sales Reports',
                                  fontweight: wt400,
                                  height: 45,
                                  backgroundColor: value.currentItem == 'Sales Reports'
                                      ? blue3F9D
                                      : whiteFFFF,
                                  textColor: value.currentItem == 'Sales Reports'
                                      ? whiteFFFF
                                      : grey5454,
                                  onPressed: () {
                                    value.updateString('Sales Reports');
                                    final now = DateTime.now();
                                    final start = DateTime(now.year, now.month, now.day);
                                    final end = start.add(
                                        const Duration(hours: 23, minutes: 59, seconds: 59));
                                    saleExPro.fetchSalesReportForSe(userId, start, end);
                                    saleExPro.resetToToday();
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return value.currentItem == 'Dashboard'
                              ? ReportDashboard_Screen(userId: userId, regionId: regionId)
                              : ReportSalesReport_Screen(userId: userId);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
