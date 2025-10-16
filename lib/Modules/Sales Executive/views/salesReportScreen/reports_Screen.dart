import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportDashboard_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class ReportScreen extends StatelessWidget {
  final String userId, regionId, fromWhere;

  const ReportScreen({
    super.key,
    required this.userId,
    required this.regionId,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 800; // 👈 Responsive breakpoint

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: fromWhere == "SALES_MANAGER"
          ? Appbar_Widget(
        title: "Reports",
        fontSize: isWeb ? 18 : 16,
        fontWeight: wt600,
      )
          : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000), // 👈 Limit width for web
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              vertical: isWeb ? 32 : 16,
              horizontal: isWeb ? 24 : 8,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Consumer<MainProvider>(
                  builder: (context81, value, child) {
                    return Row(
                      mainAxisAlignment: isWeb
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.spaceEvenly,
                      children: [
                        PrimaryButton_Widget(
                          text: 'Dashboard',
                          fontweight: wt400,
                          shapeBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          height: isWeb ? 50 : 45,
                          width: isWeb ? 220 : size.width / 2.2,
                          backgroundColor: value.currentItem == 'Dashboard'
                              ? blue3F9D
                              : whiteFFFF,
                          textColor: value.currentItem == 'Dashboard'
                              ? whiteFFFF
                              : grey5454,
                          onPressed: () => value.updateString('Dashboard'),
                        ),
                        const SizedBox(width: 16),
                        Consumer<SalesExecutiveProvider>(
                          builder: (context23, saleExPro, child) {
                            return PrimaryButton_Widget(
                              text: 'Sales Reports',
                              fontweight: wt400,
                              shapeBorder: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              height: isWeb ? 50 : 45,
                              width: isWeb ? 220 : size.width / 2.2,
                              backgroundColor:
                              value.currentItem == 'Sales Reports'
                                  ? blue3F9D
                                  : whiteFFFF,
                              textColor:
                              value.currentItem == 'Sales Reports'
                                  ? whiteFFFF
                                  : grey5454,
                              onPressed: () {
                                value.updateString('Sales Reports');
                                DateTime now = DateTime.now();
                                DateTime startOfDay = DateTime(now.year, now.month, now.day);
                                DateTime endOfDay = startOfDay.add(
                                  const Duration(hours: 23, minutes: 59, seconds: 59),
                                );
                                saleExPro.fetchSalesReportForSe(
                                  userId,
                                  startOfDay,
                                  endOfDay,
                                );
                                saleExPro.resetToToday();
                              },
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                Consumer<MainProvider>(
                  builder: (context55, value, child) {
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: value.currentItem == 'Dashboard'
                          ? ReportDashboard_Screen(
                        key: const ValueKey('Dashboard'),
                        userId: userId,
                        regionId: regionId,
                      )
                          : ReportSalesReport_Screen(
                        key: const ValueKey('SalesReports'),
                        userId: userId,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
