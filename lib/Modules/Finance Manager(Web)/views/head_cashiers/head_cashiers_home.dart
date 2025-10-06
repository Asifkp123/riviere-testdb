import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../Controllers/dashboardScreenController.dart';
import '../../Controllers/financeManagerMainProvider.dart';
import '../../model/modelClass.dart';
import 'head_cashiers_tabsubpage.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';


class HeadCashiersHome extends StatelessWidget {
  HeadCashiersHome({super.key});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Consumer<FinanaceManagerMainProvider>(
          builder: (context1,value1,child) {
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (value1.filteredHeadCashiersList.isEmpty) {
            //     value1.
            //   }
            // });
            return Consumer<FinanceManagerProvider>(
                builder: (context, value, child) {
              String selectedCategory = value.selectedTab;

              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text_Widget(
                    text: "Head Cashiers",
                    fontSize: 24,
                    fontweight: FontWeight.w500,
                  ),
                  sizedBoxHT20,
                  value1.isHeadCashiersLoading?
                      Center(
                       child:  Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           CircularProgressIndicator(
                              strokeWidth: 3.0,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                            ),
                         ],
                       ),
                      ):
                  buildCustomTabBarWithVacationFilter(
                    tabs: value1.regionsListForFM.isEmpty
                        ? ['All']
                        : ['All', ...value1.regionsListForFM.map((region) => region.regionName).toList()],
                    onTabChanged: (String selectedRegion) {
                      String regionId = "All";

                      if (selectedRegion != "All") {
                        final selectedRegionModel = value1.regionsListForFM.firstWhere(
                              (region) => region.regionName == selectedRegion,
                          orElse: () => RegionModelForFc("", "", false),
                        );
                        regionId = selectedRegionModel.regionId;
                      }
                      value1.searchController.clear();
                      value1.isVacationFilterActive = false;
                      value1.getHeadCashiers(regionId);
                      value1.fetchSettlementForCashier(regionId);
                    },
                    isVacationActive: value1.isVacationFilterActive,
                    onVacationToggle: () {
                      value1.toggleVacationFilter();
                    },
                  ),
                  getContentForSelectedCategory(selectedCategory, context, value1.regionsListForFM),

                ],
              );
            }
            );
          }
        ),
      ),
    );
  }
}

Widget getContentForSelectedCategory(String category, BuildContext context, List<RegionModelForFc> regionsList) {
  if (category == "All") {
    return const HeadCashiersTabsubpage();
  }
  bool regionExists = regionsList.any((region) => region.regionName == category);

  if (regionExists) {
    return const HeadCashiersTabsubpage();
  } else {
    return const Center(
      child: Text(
        "No Data Available",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
    );
  }
}

class HeadCashiersTabsubpage extends StatelessWidget {
  const HeadCashiersTabsubpage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: whiteFFFF,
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
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT20,
            value.filteredHeadCashiersList.isEmpty?
            Text("No Head cashier"):
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 5, // Increased height
                crossAxisSpacing: 14,
                crossAxisCount: 2,
                mainAxisSpacing: 14,
              ),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: value.filteredHeadCashiersList.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                final StaffDetailsClass staff = value.filteredHeadCashiersList[index];
                String staffId = staff.staffId ?? staff.staffEmployeeId ?? '';
                String regionId = staff.staffRegionId ?? '';
                double totalAmount = 0.0;
                for (var cashier in value.cashierDataList) {
                  if (cashier.cashierId == regionId) {
                    totalAmount = cashier.totalCashReceived;
                    break;
                  }
                }
        
                String formattedAmount = "AED ${totalAmount.toStringAsFixed(2)}";
        
                return InkWell(
                  onTap: ()async {
                    value.getSettlementDataForHeadCash(regionId);
                   await value.getStaffNamesFromSettlement(staff.staffRegionId);
                    provider.showHeadCashierInfo(staff);
        
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 13.5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              staff.staffImage != null && staff.staffImage.isNotEmpty
                                  ? Image.network(
                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff.staffImage}",
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/person.png",
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  );
                                },
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value: loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                          : null,
                                    ),
                                  );
                                },
                              )
                                  : Image.asset(
                                "assets/person.png",
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              SizedBox(width: 8), // Assuming sizedBoxWT8 is SizedBox(width: 8)
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: staff.staffName,
                                      fontSize: 14, // Reduced for consistency
                                      fontweight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    sizedBoxHT5,
                                    Text_Widget(
                                      text: "EMP ID : ${staff.staffEmployeeId}",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                    sizedBoxHT5,
                                    Text_Widget(
                                      text: "Today Closed Amount",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Flexible(
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text_Widget(
                                  text: staff.vacationCustomer,
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: Colors.red,
                                ),
                                SizedBox(height: 20), // Reduced from sizedBoxHT8
                                Text_Widget(
                                  text: formattedAmount,
                                  fontSize: 16,
                                  fontweight: FontWeight.w500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTabBarForFM extends StatelessWidget {
  final List<String> tabs;
  final Function(String) onTabChanged;
  final String initialTab;

  const CustomTabBarForFM({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialTab = 'All',
  });

  BoxDecoration _buildContainerDecoration({
    required BuildContext context,
    required bool isSelected
  }) {
    return BoxDecoration(
      color: isSelected ? blue3F9D : whiteFFFF,
      border: Border.all(color: isSelected ? blue3F9D : grey9B9B),
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: -0.25,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<FinanceManagerProvider>(
      builder: (context, tabProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: tabs.map((tab) {
              bool isSelected = tabProvider.selectedTab == tab;
              return GestureDetector(
                onTap: () {

                  tabProvider.selectTab(tab);

                  onTabChanged(tab);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: _buildContainerDecoration(
                      context: context,
                      isSelected: isSelected
                  ),
                  child: Text_Widget(
                    text: tab,
                    fontSize: font14,
                    fontweight: wt400,
                    color: isSelected ? whiteFFFF : black0000,
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

Widget buildCustomTabBarWithVacationFilter({
  required List<String> tabs,
  required Function(String) onTabChanged,
  required bool isVacationActive,
  required VoidCallback onVacationToggle,
}) {
  return Row(
    children: [
      Expanded(
        child: CustomTabBarForFM(
          tabs: tabs,
          onTabChanged: onTabChanged,
        ),
      ),


      Padding(
        padding: const EdgeInsets.only(left: 10),
        child: InkWell(
          onTap: onVacationToggle,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isVacationActive ? Colors.red : Colors.white,
              border: Border.all(
                color: isVacationActive ? Colors.red : Colors.grey,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "On Vacation",
              style: TextStyle(
                color: isVacationActive ? Colors.white : Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}