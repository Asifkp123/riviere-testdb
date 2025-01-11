import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/sales_by_card_all.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/custom_tabs_for_BM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/sales_by_card_all.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../widgets/custom_tabs_for_BM.dart';

class SalesByCardForGM extends StatelessWidget {
  SalesByCardForGM({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Aminah Zahra',
    'Khalid Al-Mansoor',
    'Fatima Noor',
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
                          const Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: black1B1F,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Sales By Card',
                            fontSize: 16,
                            fontweight: wt600,
                            color: black1111,
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: CustomTabBarForGM(
                          tabs: _names,
                          onTabChanged: (selectedTab) {
                            value.selectTab(selectedTab);
                          },
                        ),
                      ),
                      Expanded(
                          child: _getContentForSelectedCategoryGM(
                              selectedCategory, context)),
                    ],
                  ),
                ),
              ),
              Expanded(flex: 1, child: buildSummarySectionGM()),
            ],
          );
        }),
      ),
    );
  }

  Widget _getContentForSelectedCategoryGM(String category, BuildContext context) {
    switch (category) {
      case "All":
        return const SalesByCardAllGM();
      case "Ariff Muhammed":
        return const Text('Ariff Muhammed');
      case "Aminah Zahra":
        return const Text('Aminah Zahra');
      case "Khalid Al-Mansoor":
        return const Text('Khalid Al-Mansoor');
      case "Fatima Noor":
        return const Text('Fatima Noor');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }

  Widget buildSummarySectionGM() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeaderGM(),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Total Routes', '500', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Completed', '450', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Pending Routes', '50', Colors.red),
        ],
      ),
    );
  }

  Widget _buildTotalRoutesCardGM(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryColumnGM(String value, String label) {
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
                        color: Colors.green,
                      ),
                    ),
                    TextSpan(
                      text: ' AED',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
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
                  color: Colors.green,
                ),
              ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSalesByCardHeaderGM() {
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
                  Image.asset('assets/icons/salesByCardIcon.png', scale: 2.5),
                  const SizedBox(width: 8),
                  const Text(
                    'Sales By Card',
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
              _buildSummaryColumnGM('20', 'Count'),
              _buildSummaryColumnGM('170 AED', 'Payments'),
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 16),
          blurRadius: 16,
          spreadRadius: -2,
        ),
      ],
    );
  }
}
