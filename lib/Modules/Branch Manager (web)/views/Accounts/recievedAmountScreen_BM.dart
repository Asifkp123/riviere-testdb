import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../../Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import '../../../Finance Manager(Web)/views/Corporate Customers/widgets/custom_tabs_for_FM.dart';
import '../../../Finance Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';

class RecievedAmountScreenBM extends StatelessWidget {
  RecievedAmountScreenBM({super.key});
  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Zainul Abidin',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child:
            Consumer<FinanceManagerProvider>(builder: (context, value, child) {
          String selectedCategory = value.selectedTab;
          return Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyF4F5),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: whiteEBEB.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  1, 1), // Changes position of shadow
                            ),
                          ]),
                      child: Icon(
                        CupertinoIcons.back,
                        size: 25,
                        color: black0000,
                      ),
                    ),
                    sizedBoxWT25,
                    Text_Widget(
                      text: 'Received Amount',
                      fontSize: font18,
                      fontweight: wt500,
                      color: black0000,
                    )
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(color: greyF4F5),
                      boxShadow: [
                        BoxShadow(
                          color: whiteEBEB.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset:
                              const Offset(1, 1), // Changes position of shadow
                        ),
                      ]),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          child: Column(
                            children: [
                              sizedBoxHT20,
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CustomTabBarForFM(
                                  tabs: _names,
                                  onTabChanged: (selectedTab) {
                                    value.selectTab(selectedTab);
                                  },
                                ),
                              ),
                              sizedBoxHT20,
                              Expanded(
                                  child: _getContentForSelectedCategory(
                                      selectedCategory, context)),
                            ],
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: _buildSummarySection()),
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
        return const TotalReceivedAmountScreen();
      case "Ariff Muhammed":
        return const Text_Widget(
          text: 'Ariff Muhammed',
          fontSize: 14,
          color: grey5454,
        );
      case "Zainul Abidin":
        return const Text_Widget(
          text: 'Zainul Abidin',
          fontSize: 14,
          color: grey5454,
        );
      default:
        return const Center(
            child: Text_Widget(
          text: "No Data Available",
          fontSize: 14,
          color: grey5454,
        ));
    }
  }

  Widget _buildSummarySection() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeader(),
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Total Routes', '500', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Completed', '450', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Pending Routes', '50', Colors.red),
        ],
      ),
    );
  }

  Widget _buildTotalRoutesCard(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor,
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

  Widget _buildSalesByCardHeader() {
    return Container(
      width: double.infinity,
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
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      child: Column(
        children: [
          Text_Widget(
              text: "10,460 AED",
              fontSize: 32,
              fontweight: wt800,
              color: green3F9D2C),
          sizedBoxHT8,
          Text_Widget(
              text: "Total Received Amount",
              fontSize: 12,
              fontweight: wt500,
              color: grey5454)
        ],
      ),
    );
  }
}
