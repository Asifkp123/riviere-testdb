import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customer_detail_screen.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Head Cashier/views/Credit Settlement/credit_settlement.dart';
import '../../../Controllers/dashboardScreenController.dart';
import '../../../Controllers/finance_manager_controllers.dart';
import '../../../model/modelClass.dart';
import '../widgets/custom_tabs_for_FM.dart';
import 'abuDhabi_details_screen.dart';

class CorporateCustomersScreen extends StatelessWidget {
  final String? jobRole;
  final String? staffId;
  CorporateCustomersScreen({super.key, this.jobRole, this.staffId});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
          return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
            String selectedCategory = value.selectedTab;
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (!value2.hasInitialDataFetchCreditSettle &&
            //       value2.filteredCorporateCustomerList.isEmpty &&
            //       !value2.isLoading) {
            //     print("Initial load - fetching all Credit settlement data");
            //     value2.fetchCorporateCustomer();
            //   }
            // });

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomTabBarForFM(
                              tabs: [
                                "All",
                                ...value2.regionsListForFM
                                    .map((region) => region.regionName)
                                    .toList()
                              ],
                              onTabChanged: (selectedTab) {},
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        getContentForSelectedCategory(
                            selectedCategory, context, value2.regionsListForFM,value2,staffId??'',jobRole??''),

                      ],
                    ),
                  ),
                ),
                Consumer<FinanaceManagerMainProvider>(
                  builder: (context, va, _) {
                    if (va.corporateDocCount <= 0) {
                      return const SizedBox();
                    }

                    int totalPages =
                    (va.corporateDocCount / va.corporatePageSize).ceil();
                    if (totalPages < 1) totalPages = 1;

                    int startPage =
                    (va.corporateCurrentPageIndex + 1 - 4).clamp(1, totalPages);
                    int endPage =
                    (startPage + 9).clamp(startPage, totalPages);

                    return Container(
                      width: width,
                      height: height / 17,
                      padding: EdgeInsets.only(left: width / 185),
                      decoration: BoxDecoration(
                        color: clFFFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, -4),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: width / 10),

                          /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                          Row(
                            children: [
                              /// ⬅ Previous
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isCorporateLoading ||
                                      va.corporateCurrentPageIndex <= 0
                                      ? null
                                      : () => va.fetchCorporateCustomersAtPage(
                                    va.corporateCurrentPageIndex - 1,
                                  ),
                                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),

                              /// 🔄 Loader OR Page Numbers
                              if (va.isCorporateLoading)
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    for (int i = startPage; i <= endPage; i++)
                                      InkWell(
                                        onTap: () =>
                                            va.fetchCorporateCustomersAtPage(i - 1),
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: width / 350),
                                          padding: EdgeInsets.all(width / 220),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              strokeAlign: 0.5,
                                              color:
                                              va.corporateCurrentPageIndex + 1 == i
                                                  ? grey9B9B
                                                  : Colors.transparent,
                                              width: 0.5,
                                            ),
                                            borderRadius: BorderRadius.circular(5.0),
                                          ),
                                          child: Text(
                                            '$i',
                                            style: TextStyle(
                                              color:
                                              va.corporateCurrentPageIndex + 1 == i
                                                  ? cl000000
                                                  : grey9B9B,
                                              fontSize: width / 125,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                              const SizedBox(width: 10),

                              /// ➡ Next
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isCorporateLoading ||
                                      (va.corporateCurrentPageIndex + 1) >=
                                          totalPages
                                      ? null
                                      : () => va.fetchCorporateCustomersAtPage(
                                    va.corporateCurrentPageIndex + 1,
                                  ),
                                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(width: width / 10),
                        ],
                      ),
                    );
                  },
                )
              ],
            );
          });
        });
  }
  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider,String staffId,String jobrole) {

    if (category == "All") {
      return CorporateCustomerList(jobRole: jobrole,staffId: staffId,);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredCorporateCustomerList.isNotEmpty) {
        return  CorporateCustomerList(jobRole: jobrole,staffId: staffId,);
      } else if (provider.isCorporateLoading) {
        return const Center(
          child: CircularProgressIndicator(),
        );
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
}
class CorporateCustomersScreengGM extends StatelessWidget {
  final String? jobRole;
  final String? staffId;
  CorporateCustomersScreengGM({super.key, this.jobRole, this.staffId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
          return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
            String selectedCategory = value.selectedTab;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // Search Bar
                              Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30.0),
                                  ),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: value2.corporateSearchController,
                                  onChanged: (query) {
                                    value2.clearDateFilter();
                                    value2.searchCorporateCustomers(query);
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'Search Corporate Customers...',
                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: Colors.grey[600],
                                    ),
                                    suffixIcon: value2.corporateSearchQuery.isNotEmpty
                                        ? IconButton(
                                      icon: Icon(Icons.clear, size: 18),
                                      onPressed: () {
                                        value2.clearCorporateCustomerSearch();
                                      },
                                    )
                                        : null,
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(30.0)),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),

                              // Date Filter
                              Container(
                                width: 165,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(30.0),
                                  ),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: value2.toDateController,
                                  readOnly: true,
                                  onTap: () {
                                    value2.selectToDate(context);
                                  },
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: Colors.grey[700],
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Select Date',
                                    hintStyle: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15,
                                      color: Colors.grey[700],
                                    ),
                                    prefixIcon: Icon(
                                      Icons.calendar_today,
                                      color: Colors.grey[600],
                                      size: 16,
                                    ),
                                    suffixIcon: value2.selectedToDate != null
                                        ? IconButton(
                                      icon: Icon(Icons.clear, size: 16),
                                      onPressed: () {
                                        value2.clearDateFilter();
                                      },
                                    )
                                        : null,
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(30.0),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(30.0)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Region Tabs
                        Row(
                          children: [
                            CustomTabBarForFM(
                              tabs: [
                                "All",
                                ...value2.regionsListForFM
                                    .map((region) => region.regionName)
                                    .toList()
                              ],
                              onTabChanged: (selectedTab) {},
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        getContentForSelectedCategory(
                            selectedCategory, context, value2.regionsListForFM, value2, staffId ?? '', jobRole ?? ''),

                      ],
                    ),
                  ),
                ),
                Consumer<FinanaceManagerMainProvider>(
                  builder: (context, va, _) {
                    if (va.corporateDocCount <= 0) {
                      return const SizedBox();
                    }

                    int totalPages =
                    (va.corporateDocCount / va.corporatePageSize).ceil();
                    if (totalPages < 1) totalPages = 1;

                    int startPage =
                    (va.corporateCurrentPageIndex + 1 - 4).clamp(1, totalPages);
                    int endPage =
                    (startPage + 9).clamp(startPage, totalPages);

                    return Container(
                      width: width,
                      height: height / 17,
                      padding: EdgeInsets.only(left: width / 185),
                      decoration: BoxDecoration(
                        color: clFFFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, -4),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(width: width / 10),

                          /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                          Row(
                            children: [
                              /// ⬅ Previous
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isCorporateLoading ||
                                      va.corporateCurrentPageIndex <= 0
                                      ? null
                                      : () => va.fetchCorporateCustomersAtPage(
                                    va.corporateCurrentPageIndex - 1,
                                  ),
                                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),

                              /// 🔄 Loader OR Page Numbers
                              if (va.isCorporateLoading)
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    for (int i = startPage; i <= endPage; i++)
                                      InkWell(
                                        onTap: () =>
                                            va.fetchCorporateCustomersAtPage(i - 1),
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: width / 350),
                                          padding: EdgeInsets.all(width / 220),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              strokeAlign: 0.5,
                                              color:
                                              va.corporateCurrentPageIndex + 1 == i
                                                  ? grey9B9B
                                                  : Colors.transparent,
                                              width: 0.5,
                                            ),
                                            borderRadius: BorderRadius.circular(5.0),
                                          ),
                                          child: Text(
                                            '$i',
                                            style: TextStyle(
                                              color:
                                              va.corporateCurrentPageIndex + 1 == i
                                                  ? cl000000
                                                  : grey9B9B,
                                              fontSize: width / 125,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                              const SizedBox(width: 10),

                              /// ➡ Next
                              SizedBox(
                                height: width / 50,
                                width: width / 50,
                                child: ElevatedButton(
                                  onPressed: va.isCorporateLoading ||
                                      (va.corporateCurrentPageIndex + 1) >=
                                          totalPages
                                      ? null
                                      : () => va.fetchCorporateCustomersAtPage(
                                    va.corporateCurrentPageIndex + 1,
                                  ),
                                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: cl000000,
                                    size: width / 142.51,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(width: width / 10),
                        ],
                      ),
                    );
                  },
                )
              ],
            );
          });
        });
  }

  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider, String staffId, String jobrole) {
    if (category == "All") {
      return CorporateCustomerListgm(jobRole: jobrole, staffId: staffId);
    } else if (provider.isCorporateLoading) {
      return const Center(
        child: CircularProgressIndicator(color: blue8ED0,),
      );
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredCorporateCustomerList.isNotEmpty) {
        return CorporateCustomerListgm(jobRole: jobrole, staffId: staffId);
      } else if (provider.isCorporateLoading) {
        return const Center(
          child: CircularProgressIndicator(color: blue8ED0,),
        );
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

  BoxDecoration _buildContainerDecoration(
      {required BuildContext context, required bool isSelected}) {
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
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context1, value, child) {
          return Consumer<FinanceManagerProvider>(
            builder: (context, tabProvider, child) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: tabs.map((tab) {
                    bool isSelected = tabProvider.selectedTab == tab;
                    return GestureDetector(
                      // onTap: value.isLoadinggg ? null : () {
                      //   // value.clearCreditSettlementReportSearch();
                      //   // value.clearCreditSettlementDateFilter();
                      //   value.clearFiltersForPaymentStatus();
                      //   value.clearCorporateCustomerSearch();
                      //   tabProvider.selectTab(tab);
                      //
                      //   if (tab == "All") {
                      //     value.fetchCorporateCustomer(isNext: true);
                      //     value.selectedRegionCustId='';
                      //   } else {
                      //     String? regionId;
                      //     for (var region in value.regionsListForFM) {
                      //       if (region.regionName == tab) {
                      //         regionId = region.regionId;
                      //         value.selectedRegionCustId = regionId;
                      //         break;
                      //       }
                      //     }
                      //
                      //     if (regionId != null) {
                      //       value.fetchCorporateCustomer(regionId: regionId,isNext: true);
                      //     } else {
                      //       print("Region not found: $tab");
                      //       value.fetchCorporateCustomer(isNext: true);
                      //     }
                      //   }
                      //
                      //   onTabChanged(tab);
                      // },
                      onTap: value.isCorporateLoading
                          ? null
                          : () {
                        tabProvider.selectTab(tab);

                        value.clearFiltersForPaymentStatus();
                        value.clearCorporateCustomerSearch();

                        /// 🔄 Reset pagination like paymentRefresh
                        value.corporateRefresh();

                        if (tab == "All") {
                          value.fetchInitialCorporateCustomers();
                        } else {
                          final region = value.regionsListForFM.firstWhere(
                                (r) => r.regionName == tab,
                            orElse: () => throw Exception("Region not found"),
                          );

                          value.fetchInitialCorporateCustomers(
                            regionId: region.regionId,
                          );
                        }

                        onTabChanged(tab);
                      },


                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: _buildContainerDecoration(
                            context: context, isSelected: isSelected),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: tab,
                              fontSize: font14,
                              fontweight: wt400,
                              color: isSelected ? whiteFFFF : black0000,
                            ),
                            if (value.isCorporateLoading && isSelected) ...[
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    isSelected ? whiteFFFF : black0000,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          );
        });
  }
}

class CorporateCustomerList extends StatelessWidget {
   String jobRole;
   String staffId;
   CorporateCustomerList({
    Key? key,
    required this.jobRole,
    required this.staffId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Consumer<FinanaceManagerMainProvider>(
      builder: (context, value, child) {
        return value.isCorporateLoading
            ? CircularProgressIndicator(color: Colors.transparent)
            : value.filteredCorporateCustomerList.isEmpty
            ? Center(
          child: SizedBox(
            height: 100,
            width: 150,
            child: Center(child: Text("No data found...")),
          ),
        )
            : ListView.builder(
          itemCount: value.filteredCorporateCustomerList.length,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            var item = value.filteredCorporateCustomerList[index];
            var bottle = item.fiveGallonBottle.isNotEmpty
                ? item.fiveGallonBottle.first
                : null;

            return InkWell(

              onTap: () async{
                print('ggggggggggggggggggggg');
                print(staffId,);
                print(jobRole,);
                provider.showCorporateCustomer2Screen(item,staffId,jobRole);
                value.clearFiltersForPaymentStatus();
                await value.getGrandTotal(item.customerId);

              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x19000000),
                        offset: Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Color(0x33000000),
                        offset: Offset(0, 8),
                        blurRadius: 16,
                        spreadRadius: -1,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Image.asset('assets/images/user 2.png',
                          scale: 2),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.customerName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            item.customerPhone,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            bottle != null
                                ? '${bottle.totalPrice.toStringAsFixed(1)} AED'
                                : '0 AED',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            bottle != null
                                ? '${bottle.totalCount.toStringAsFixed(1)} Bottles'
                                : '0 Bottles',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                           Text(
                             item.dueDate.isNotEmpty
                                 ? 'Due on ${item.dueDate}'  
                                 : 'No Due Date',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
class CorporateCustomerListgm extends StatelessWidget {
   String jobRole;
   String staffId;
   CorporateCustomerListgm({
    Key? key,
    required this.jobRole,
    required this.staffId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Consumer<FinanaceManagerMainProvider>(
      builder: (context, value, child) {
        return value.corporatesCustomerLoader
            ? CircularProgressIndicator(color: Colors.transparent)
            : value.filteredCorporateCustomerList.isEmpty
            ? Center(
          child: SizedBox(
            height: 100,
            width: 150,
            child: Center(child: Text("No data found...")),
          ),
        )
            : ListView.builder(
          itemCount: value.filteredCorporateCustomerList.length,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            var item = value.filteredCorporateCustomerList[index];
            var bottle = item.fiveGallonBottle.isNotEmpty
                ? item.fiveGallonBottle.first
                : null;

            return InkWell(
              onTap: () async{
                print('ggggggggggggggggggggg');
                print(staffId,);
                print(jobRole,);
                // provider.showCorporateCustomer2Screen(item,staffId,jobRole);
                callNext(CorporateCustomer2DetailScreenGM(staffId:item.staffId,staffJobRole: jobRole,customer:item ,), context);
                value.clearFiltersForPaymentStatus();
                await value.getGrandTotal(item.customerId);

              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x19000000),
                        offset: Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Color(0x33000000),
                        offset: Offset(0, 8),
                        blurRadius: 16,
                        spreadRadius: -1,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Image.asset('assets/images/user 2.png',
                          scale: 2),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.customerName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            item.customerPhone,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            bottle != null
                                ? '${bottle.totalPrice.toStringAsFixed(1)} AED'
                                : '0 AED',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            bottle != null
                                ? '${bottle.totalCount.toStringAsFixed(1)} Bottles'
                                : '0 Bottles',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                           Text(
                             item.dueDate.isNotEmpty
                                 ? 'Due on ${item.dueDate}'
                                 : 'No Due Date',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
