import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportDashboard_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/reportDashboard_ScreenForTab.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/salesReport_ScreenForTab.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

class SalesExecutiveReportScreen extends StatelessWidget {
  const SalesExecutiveReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Reports",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Consumer<SalesExecutiveScreenProvider>(
                builder: (context, value, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PrimaryButton_Widget(
                        text: 'Dashboard',
                        fontweight: wt400,
                        shapeBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        height: 45,
                        width: width / 2.2,
                        backgroundColor: value.selectedTab == 'Dashboard'
                            ? blue3F9D
                            : whiteFFFF,
                        textColor: value.selectedTab == 'Dashboard'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.selectTab('Dashboard'); // Corrected here
                        },
                      ),
                      PrimaryButton_Widget(
                        text: 'Sales Reports',
                        fontweight: wt400,
                        shapeBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        height: 45,
                        width: width / 2.2,
                        backgroundColor: value.selectedTab == 'Sales Reports'
                            ? blue3F9D
                            : whiteFFFF,
                        textColor: value.selectedTab == 'Sales Reports'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.selectTab('Sales Reports'); // This is correct
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            Consumer<SalesExecutiveScreenProvider>(
                builder: (context, value, child) {
              return value.selectedTab == 'Dashboard'
                  // ? const ReportDashboard_Screen()
                  ? const ReportDashboard_ScreenForTab()
                  :  ReportSalesReport_Screen(userId: '',);
            }),
          ],
        ),
      ),
    );
  }
}
