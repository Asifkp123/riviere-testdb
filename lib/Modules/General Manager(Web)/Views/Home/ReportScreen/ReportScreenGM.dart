import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/salesReport_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/serviceReport_GM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'complaintsReport_GM.dart';
import 'newCustomerReport_GM.dart';

class ReportScreen_GM extends StatelessWidget {
  const ReportScreen_GM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteEBEB)),
        child: Consumer<MainProvider>(builder: (context, value, child) {
          return Column(
            children: [
              ReportTabButton(),
              sizedBoxHT35,
              Expanded(
                child: value.currentReportTab == 'Sales'
                    ? SalesReportGM()
                    : value.currentReportTab == 'New Customers'
                        ? NewCustomerReportGM()
                        : value.currentReportTab == 'Service'
                            ? ServiceReportGM()
                            : ComplaintsReportGM(),
              ),
              sizedBoxHT16,
            ],
          );
        }),
      ),
    );
  }
}

class ReportTabButton extends StatelessWidget {
  ReportTabButton({
    Key? key,
  }) : super(key: key);

  final List<String> TabName = [
    'Sales',
    'New Customers',
    'Service',
    'Complaints',
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var width = constraints.maxWidth;

        return Consumer<MainProvider>(
          builder: (context, value, child) {
            return GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: width > 900 ? 4 : 2,
                mainAxisExtent: 45,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: TabName.length,
              itemBuilder: (context, index) {
                final category = TabName[index];
                final isSelected = value.currentReportTab == category;
                return GestureDetector(
                  onTap: () {
                    value.updateReportTab(category); // Dynamically update tab
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 42,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                      color: isSelected ? blue8ED0 : Colors.white,
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: category,
                        fontSize: 14,
                        fontweight: wt600,
                        color: isSelected ? whiteFFFF : black0000,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
