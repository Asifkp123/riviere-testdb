import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/views/total_recieved_amount_screenBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/widgets/custom_tabs_for_BM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class TotalRecievedAmountDetailScreenForGM extends StatelessWidget {
  TotalRecievedAmountDetailScreenForGM({super.key});
  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Zainul Abidin',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForGM>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<DashboardScreenProviderForGM>(
            builder: (context, value, child) {
          String selectedCategory = value.selectedTab;
          return Column(
            children: [
              _buildHeaderWithBackButtonGM(context),
              sizedBoxHT10,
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
                                  provider.selectedTab != 'All'
                                      ? Row(
                                          children: [
                                            sizedBoxWT8,
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              child: Image.asset(
                                                "assets/web/images/ariffkhanimage.png",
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
                                    child: CustomTabBarForGM(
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
                                  child: _getContentForSelectedCategoryGM(
                                      selectedCategory, context)),
                            ],
                          ),
                        ),
                      ),
                      Expanded(flex: 1, child: _buildSummarySectionGM()),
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

  Widget _getContentForSelectedCategoryGM(
      String category, BuildContext context) {
    switch (category) {
      case "All":
        return const TotalReceivedAmountScreenForGM();
      case "Ariff Muhammed":
        return const Text('Ariff Muhammed');
      case "Zainul Abidin":
        return const Text('Zainul Abidin');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }

  Widget _buildSummarySectionGM() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          Container(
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
                )
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('13,360 AED',
                    style: TextStyle(
                        fontSize: 32, fontWeight: wt800, color: Colors.green)),
                sizedBoxHT8,
                Text('Total Sales Amount',
                    style: TextStyle(
                        fontSize: 12, fontWeight: wt500, color: grey5454)),
              ],
            ),
          ),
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

  Widget _buildHeaderWithBackButtonGM(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForGM>(context);
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: whiteEBEB)),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => provider.backToPreviousScreen(),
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
            'Total Received Amount Amount',
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
