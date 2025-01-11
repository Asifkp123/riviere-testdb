import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/custom_tabs_for_BM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/tableDataForCouponBookSale.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CouponBookSaleDetailScreenHC extends StatelessWidget {
  CouponBookSaleDetailScreenHC({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Aminah Zahra',
    'Khalid Al-Mansoor',
    'Fatima Noor',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<DashboardScreenControllerForGM>(
            builder: (context, value, child) {
          String selectedCategory = value.selectedTab;
          return Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () =>
                          provider.backToPreviousHeadCashierInfoScreen(),
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              offset: Offset(0, 1),
                              blurRadius: 2,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: Colors.black),
                      ),
                    ),
                    sizedBoxWT10,
                    const Text(
                      'Coupon Book Sale',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: whiteEBEB)),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                provider.selectedTab != 'All'
                                    ? Row(
                                        children: [
                                          sizedBoxWT8,
                                          Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                            child: Image.asset(
                                              "assets/images/ariffkhanimage.png",
                                              scale: 16,
                                            ),
                                          ),
                                          sizedBoxWT8,
                                          Column(
                                            children: [
                                              Text_Widget(
                                                text: "Arif Khan",
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              sizedBoxHT5,
                                              Text_Widget(
                                                text: "EMP ID : 1244",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              )
                                            ],
                                          ),
                                        ],
                                      )
                                    : SizedBox(),
                                SizedBox(
                                  width: 10,
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: CustomTabBarForBM(
                                    tabs: _names,
                                    onTabChanged: (selectedTab) {
                                      provider.selectTab(selectedTab);
                                    },
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Expanded(
                                child: _getContentForSelectedCategory(
                                    selectedCategory, context)),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: SummerySection(
                          title: "Coupon Book Sale",
                          amount: '1234',
                          count: '60',
                          iconImg: "assets/finantialManager/couponbooksale.png",
                          themeColor: Color(0xFF9913A2),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return TableDataForCouponBookSale();
      case "Ariff Muhammed":
        return TableDataForCouponBookSale();
      case "Aminah Zahra":
        return TableDataForCouponBookSale();
      case "Khalid Al-Mansoor":
        return TableDataForCouponBookSale();
      case "Fatima Noor":
        return TableDataForCouponBookSale();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
