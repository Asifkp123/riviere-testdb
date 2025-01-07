import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/custom_tabs_for_BM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/constants/my_functions.dart';

import 'coupan_book_sale_for_all.dart';

class CouponBookSaleForHc extends StatelessWidget {
  CouponBookSaleForHc({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Zainul Abidin',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<DashboardScreenControllerForBM>(
            builder: (context, value, child) {
          String selectedCategory = value.selectedTab;
          return Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 100),
                        blurRadius: 100,
                        spreadRadius: -100,
                        color: Colors.black.withOpacity(0.1),
                      ),
                      BoxShadow(
                        offset: const Offset(0, 400),
                        blurRadius: 400,
                        spreadRadius: -200,
                        color: Colors.black.withOpacity(0.2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                              onTap: () {
                                back(context);
                              },
                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                size: 18,
                                color: black1B1F,
                              )),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Coupon Book Sale',
                            fontSize: 16,
                            fontweight: wt600,
                            color: black1111,
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: CustomTabBarForBM(
                          tabs: _names,
                          onTabChanged: (selectedTab) {
                            value.selectTab(selectedTab);
                          },
                        ),
                      ),
                      Expanded(
                          child: _getContentForSelectedCategory(
                              selectedCategory, context)),
                    ],
                  ),
                ),
              ),
              Expanded(flex: 1, child: _buildSummarySection()),
            ],
          );
        }),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return const CouponBookSaleForAll();
      case "Ariff Muhammed":
        return const Text('Ariff Muhammed');
      case "Zainul Abidin":
        return const Text('Zainul Abidin');

      default:
        return const Center(child: Text("No Data Available"));
    }
  }

  Widget _buildSummarySection() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeader(),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn(String value, String label) {
    final isAED = value.contains('AED');

    return Column(
      children: [
        isAED
            ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value.split(' ')[0],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: violet13A2,
                      ),
                    ),
                    const TextSpan(
                      text: ' AED',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: grey5454,
                      ),
                    ),
                  ],
                ),
              )
            : Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: violet13A2,
                ),
              ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: wt500,
            color: grey5454,
          ),
        ),
      ],
    );
  }

  Widget _buildSalesByCardHeader() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/icons/coupan.png',
                    scale: 2.5,
                    color: violet13A2,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Coupon Book Sale',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryColumn('60', 'Count'),
              _buildSummaryColumn('1875 AED', 'Payments'),
            ],
          ),
        ],
      ),
    );
  }
}
