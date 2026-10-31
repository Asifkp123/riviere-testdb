import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/firestore_pagination_widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Admin(web)/widgets/custom_dropdown_widget.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../Controllers/dashboardScreenController.dart';
import '../Controllers/finance_manager_controllers.dart';
import '../model/modelClass.dart';
import 'Corporate Customers/widgets/custom_tabs_for_FM.dart';

class FinanceSettlementTab extends StatefulWidget {
  const FinanceSettlementTab({super.key});

  @override
  State<FinanceSettlementTab> createState() => _FinanceSettlementTabState();
}

class _FinanceSettlementTabState extends State<FinanceSettlementTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final value2 =
          Provider.of<FinanaceManagerMainProvider>(context, listen: false);

      // Default to today's date when entering screen
      value2.setDefaultTodaySettlementDate();

      if (value2.regionsListForFM.isEmpty) {
        value2.fetchRegions();
      }

      final regionId = value2.selectedRegionId ?? "All";
      value2.getRoutesByRegion(context, regionId);
      value2.fetchCashiersByJobRole();

      value2.fetchCashierSettlementReportFirestore(
        regionId: regionId,
        singleDate: value2.selectedToDate,
        routeNo: value2.selectedRoute,
        staffId: value2.selectedStaffId,
        staffJobRole: value2.selectedJobRoll,
        cashierId: value2.selectedCashier?.id,
        selectedMonth: value2.selectedMonth,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
      return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 220,
                  height: 50,
                  child: CustomDropdownWidget(
                    title: '',
                    showTitle: false,
                    borderColor: grey9B9B,
                    borderRadius: 30,
                    width: 220,
                    label: 'Select Region',
                    textColor: grey5454,
                    fontSize: 14,
                    fontWeight: wt400,
                    selectedValue: (value2.selectedRegionName != null &&
                            value2.selectedRegionName!.isNotEmpty)
                        ? value2.selectedRegionName
                        : 'All',
                    items: [
                      "All",
                      ...value2.regionsListForFM
                          .map((region) => region.regionName)
                          .toList()
                    ],
                    onChanged: (selectedRegionName) async {
                      if (selectedRegionName == null) return;
                      value.selectTab(selectedRegionName);

                      if (selectedRegionName == "All") {
                        await value2.setSelectedRegion("All", "All");
                        value2.getRoutesByRegion(context, "All");
                        value2.fetchCashiersByJobRole();
                        value2.fetchCashierSettlementReportFirestore(
                          regionId: 'All',
                          singleDate: (value2.startSettlementDate == null &&
                                  value2.endSettlementDate == null)
                              ? value2.selectedToDate
                              : null,
                          routeNo: value2.selectedRoute,
                          staffId: value2.selectedStaffId,
                          staffJobRole: value2.selectedJobRoll,
                          cashierId: value2.selectedCashier?.id,
                          selectedMonth: value2.selectedMonth,
                        );
                      } else {
                        String? regionId;
                        String? regionName;
                        for (var region in value2.regionsListForFM) {
                          if (region.regionName == selectedRegionName) {
                            regionId = region.regionId;
                            regionName = region.regionName;
                            break;
                          }
                        }

                        if (regionId != null) {
                          await value2.setSelectedRegion(regionId, regionName!);
                          value2.getRoutesByRegion(context, regionId);
                          value2.fetchCashiersByJobRole();
                          value2.fetchCashierSettlementReportFirestore(
                            regionId: regionId,
                            singleDate: (value2.startSettlementDate == null &&
                                    value2.endSettlementDate == null)
                                ? value2.selectedToDate
                                : null,
                            routeNo: value2.selectedRoute,
                            staffId: value2.selectedStaffId,
                            staffJobRole: value2.selectedJobRoll,
                            cashierId: value2.selectedCashier?.id,
                            selectedMonth: value2.selectedMonth,
                          );
                        }
                      }
                    },
                    showShadow: true,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Card(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.salesByCard?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Cash(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.salesByCash?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Received Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.cashReceived?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Credit Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.pendingAmount?.toDouble() ?? item.credit?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Excess Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.excessAmount?.toDouble() ?? 0.0))}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Center(
                  child: InkWell(
                    onTap: value2.isDownloadingSettlementExcel
                        ? null
                        : () {
                            value2.downloadSettlementReportExcel(context, value2);
                          },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, 4),
                            blurRadius: 8,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Center(
                        child: value2.isDownloadingSettlementExcel
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                ),
                              )
                            : Image.asset(
                                "assets/images/vscode-icons_file-type-excel.png",
                                scale: 4,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FinanceSettlementReport(context),
          ],
        );
      });
    });
  }
}
// 666
class FinanceSettlementTabGM extends StatefulWidget {
  const FinanceSettlementTabGM({super.key});

  @override
  State<FinanceSettlementTabGM> createState() => _FinanceSettlementTabGMState();
}

class _FinanceSettlementTabGMState extends State<FinanceSettlementTabGM> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final value2 =
          Provider.of<FinanaceManagerMainProvider>(context, listen: false);

      // Default to today's date when entering screen
      value2.setDefaultTodaySettlementDate();

      if (value2.regionsListForFM.isEmpty) {
        value2.fetchRegions();
      }

      final regionId = value2.selectedRegionId ?? "All";
      value2.getRoutesByRegion(context, regionId);
      value2.fetchCashiersByJobRole();

      value2.fetchCashierSettlementReportFirestore(
        regionId: regionId,
        singleDate: value2.selectedToDate,
        routeNo: value2.selectedRoute,
        staffId: value2.selectedStaffId,
        staffJobRole: value2.selectedJobRoll,
        cashierId: value2.selectedCashier?.id,
        selectedMonth: value2.selectedMonth,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
      return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Row(
                children: [
                  Consumer<FinanaceManagerMainProvider>(
                      builder: (context,financePro,_) {
                        return Container(
                          width: 250,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: financePro.toDateController,
                            readOnly: true,
                            onTap: () {
                              
                              financePro.selectToDate(context);
                            },
                            style: GoogleFonts.poppins(
                              fontWeight:FontWeight.w500,
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                            decoration: InputDecoration(
                              hintText: 'Select Date',
                              hintStyle: GoogleFonts.poppins(
                                fontWeight:FontWeight.w400,
                                fontSize: 15,
                                color: Colors.grey[700],
                              ),
                              prefixIcon: Icon(
                                Icons.calendar_today,
                                color: Colors.grey[600],
                                size: 16,
                              ),
                              suffixIcon: (financePro.startSettlementDate != null ||
                                      financePro.endSettlementDate != null ||
                                      financePro.selectedToDate != null)
                                  ? IconButton(
                                      icon: const Icon(Icons.clear, size: 16),
                                      onPressed: () {
                                        financePro.clearDateFilter();
                                      },
                                    )
                                  : null,
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: grey9B9B),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: grey9B9B),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        );
                      }
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Consumer<FinanaceManagerMainProvider>(
                        builder: (context1,financePro,_) {
                          return SizedBox(
                            width: 165,
                            height: 50, // Adjust width as needed
                            child: CustomAutocompleteForRoute(
                              controller: financePro.routeController,
                              key: ValueKey(financePro.selectedCityRegion),
                              showTitle: false,
                              title: "",
                              hintText: "Select Routes",
                              hintTextSize: 14,
                              options:
                              financePro.getRoutesByRegion(
                                  context, financePro.selectedCityRegion),
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  financePro.setSelectedRoute(selection);
                                  print(
                                      'Selected Route: $selection');
                                }
                              },
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  financePro.setSelectedRoute('');
                                  financePro.routeController.clear();
                                  print('Route cleared');
                                }
                              },
                              borderRadius: 30,
                              borderColor: grey9B9B,
                              showShadow: true,
                            ),
                          );
                        }
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Consumer<FinanaceManagerMainProvider>(
                        builder: (context1,financePro,_) {
                          return SizedBox(
                            width: 160,
                            height: 50,
                            child: CustomDropdownWidget(
                              title: '',
                              showTitle: false,
                              borderColor: grey9B9B,
                              borderRadius: 30,
                              width: 250,
                              label: 'Staff Type',
                              textColor: grey5454,
                              fontSize: 14,
                              fontWeight: wt400,
                              selectedValue: financePro.selectedJobRoll,
                              onChanged: (val) async {
                                financePro.setSelectJobRoll(val!);
                              },
                              items: financePro.jobRoles,
                              showShadow: true,
                            ),
                          );
                        }
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Consumer<FinanaceManagerMainProvider>(
                      builder: (context, financePro, _) {
                        return SizedBox(
                          width: 165,
                          height: 50,
                          child: CustomAutocompleteForRoute(
                            controller: financePro.staffController,
                            key: ValueKey(financePro.selectedJobRoll),
                            showTitle: false,
                            title: "",
                            hintText: "Select Staff",
                            hintTextSize: 14,

                            options: financePro.staffListByRole
                                .map((e) => e.name)
                                .toList(),

                            onSelected: (String? selection) {
                              if (selection != null) {
                                final staff = financePro.staffListByRole
                                    .firstWhere((e) => e.name == selection);
                                financePro.setSelectedStaff(staff);

                                debugPrint("Selected Staff: ${staff.name} | ID: ${staff.id}");
                              }
                            },

                            onChanged: (value) {
                              if (value.isEmpty) {
                                financePro.clearSelectedStaff();
                              }
                            },

                            borderRadius: 30,
                            borderColor: grey9B9B,
                            showShadow: true,
                          ),
                        );
                      },
                    ),
                  ),
                  sizedBoxWT15,
                  Consumer<FinanaceManagerMainProvider>(
                      builder: (context1, financePro, _) {
                        return GestureDetector(
                          onTap: () {
                            financePro.fetchCashierSettlementReportFirestore(
                              regionId: financePro.selectedRegionId,
                              singleDate: (financePro.startSettlementDate == null && financePro.endSettlementDate == null)
                                  ? null
                                  : financePro.selectedToDate,
                              routeNo: financePro.selectedRoute,
                              staffId: financePro.selectedStaffId,
                              staffJobRole: financePro.selectedJobRoll,
                              cashierId: '',
                              selectedMonth: null,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 15),
                            decoration: BoxDecoration(
                              color: blue3F9D,
                              borderRadius: BorderRadius.circular(27),
                            ),
                            child: const Row(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search, color: whiteFFFF),
                              ],
                            ),
                          ),
                        );
                      }),
                  sizedBoxWT15,
                  Consumer2<FinanaceManagerMainProvider,FinanceManagerProvider>(
                      builder: (context1, financePro,financeManagePro, _) {
                        return InkWell(
                          onTap: () {
                            financePro.getRoutesByRegion(context,"All");
                            financePro.setSelectedRoute("");
                            financePro.setSelectedRegion("All","All");
                            financeManagePro.selectTab("All");
                            financePro.refreshSettlement();
                            financePro.clearDateFilter();
                            financePro.fetchCashierSettlementReportFirestore(
                              regionId: 'All',
                              singleDate: null,
                              routeNo: '',
                              staffId: '',
                              staffJobRole: '',
                              cashierId: '',
                              selectedMonth: null,
                            );
                            financePro.fetchCashiersByJobRole();
                          },
                          child: Container(
                              height: 50,
                              width: 50,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.replay,
                                  size: 30,
                                  color: black0000,
                                ),
                              )),
                        );
                      }),
                ],
              ),
            sizedBoxHT5,
            Row(
              children: [
                SizedBox(
                  width: 220,
                  height: 48,
                  child: CustomDropdownWidget(
                    title: '',
                    showTitle: false,
                    borderColor: grey9B9B,
                    borderRadius: 30,
                    width: 220,
                    label: 'Select Region',
                    textColor: grey5454,
                    fontSize: 14,
                    fontWeight: wt400,
                    selectedValue: (value2.selectedRegionName != null &&
                            value2.selectedRegionName!.isNotEmpty)
                        ? value2.selectedRegionName
                        : 'All',
                    items: [
                      "All",
                      ...value2.regionsListForFM
                          .map((region) => region.regionName)
                          .toList()
                    ],
                    onChanged: (selectedRegionName) async {
                      if (selectedRegionName == null) return;
                      value.selectTab(selectedRegionName);

                      if (selectedRegionName == "All") {
                        await value2.setSelectedRegion("All", "All");
                        value2.getRoutesByRegion(context, "All");
                        value2.fetchCashiersByJobRole();
                        value2.fetchCashierSettlementReportFirestore(
                          regionId: 'All',
                          singleDate: (value2.startSettlementDate == null &&
                                  value2.endSettlementDate == null)
                              ? value2.selectedToDate
                              : null,
                          routeNo: value2.selectedRoute,
                          staffId: value2.selectedStaffId,
                          staffJobRole: value2.selectedJobRoll,
                          cashierId: value2.selectedCashier?.id,
                          selectedMonth: value2.selectedMonth,
                        );
                      } else {
                        String? regionId;
                        String? regionName;
                        for (var region in value2.regionsListForFM) {
                          if (region.regionName == selectedRegionName) {
                            regionId = region.regionId;
                            regionName = region.regionName;
                            break;
                          }
                        }

                        if (regionId != null) {
                          await value2.setSelectedRegion(regionId, regionName!);
                          value2.getRoutesByRegion(context, regionId);
                          value2.fetchCashiersByJobRole();
                          value2.fetchCashierSettlementReportFirestore(
                            regionId: regionId,
                            singleDate: (value2.startSettlementDate == null &&
                                    value2.endSettlementDate == null)
                                ? value2.selectedToDate
                                : null,
                            routeNo: value2.selectedRoute,
                            staffId: value2.selectedStaffId,
                            staffJobRole: value2.selectedJobRoll,
                            cashierId: value2.selectedCashier?.id,
                            selectedMonth: value2.selectedMonth,
                          );
                        }
                      }
                    },
                    showShadow: true,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Card(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.salesByCard?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Cash(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.salesByCash?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Received Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.cashReceived?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Credit Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.pendingAmount?.toDouble() ?? item.credit?.toDouble() ?? 0.0))}',
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Excess Amount(AED)",
                            value: '${value2.filteredSettlementReport.fold(0.0, (sum, item) => sum + (item.excessAmount?.toDouble() ?? 0.0))}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),

                // sizedBoxWT15,
                // Center(
                //   child: InkWell(
                //     onTap: () {
                //       value2.downloadSettlementReportPDF(context, value2);
                //     },
                //     child: Container(
                //       width: 44,
                //       height: 44,
                //       decoration: BoxDecoration(
                //         color: Colors.white,
                //         borderRadius: BorderRadius.circular(8),
                //         boxShadow: [
                //           BoxShadow(
                //             color: Colors.black.withOpacity(0.2),
                //             offset: Offset(0, 4),
                //             blurRadius: 8,
                //             spreadRadius: 0,
                //           ),
                //         ],
                //       ),
                //       child: Center(
                //           child: Image.asset(
                //             "assets/images/vscode-icons_file-type-pdf2.png",
                //             scale: 4,
                //           )),
                //     ),
                //   ),
                // ),
                // sizedBoxWT10,
                Center(
                  child: InkWell(
                    onTap: value2.isDownloadingSettlementExcel
                        ? null
                        : () {
                            value2.downloadSettlementReportExcel(context, value2);
                          },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, 4),
                            blurRadius: 8,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Center(
                        child: value2.isDownloadingSettlementExcel
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                ),
                              )
                            : Image.asset(
                                "assets/images/vscode-icons_file-type-excel.png",
                                scale: 4,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FinanceSettlementReport(context),

          ],
        );
      });
    });
  }
  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider) {

    if (category == "All") {
      return FinanceSettlementReport(context);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredSettlementReport.isNotEmpty) {
        return FinanceSettlementReport(context);
      } else if (provider.hasInitialDataFetch) {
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
                  onTap: () async {
                    tabProvider.selectTab(tab);

                    if (tab == "All") {
                      await value.setSelectedRegion("All", "All");
                      value.getRoutesByRegion(context, "All");
                      value.fetchCashiersByJobRole();
                      value.fetchCashierSettlementReportFirestore(
                        regionId: 'All',
                        singleDate: (value.startSettlementDate == null && value.endSettlementDate == null)
                            ? null
                            : value.selectedToDate,
                        routeNo: value.selectedRoute,
                        staffId: value.selectedStaffId,
                        staffJobRole: value.selectedJobRoll,
                        cashierId: value.selectedCashier?.id,
                        selectedMonth: value.selectedMonth,
                      );
                    } else {
                      String? regionId;
                      String? regionName;
                      for (var region in value.regionsListForFM) {
                        if (region.regionName == tab) {
                          regionId = region.regionId;
                          regionName = region.regionName;
                          break;
                        }
                      }

                      if (regionId != null) {
                        await value.setSelectedRegion(regionId, regionName!);
                        value.getRoutesByRegion(context, regionId);
                        value.fetchCashiersByJobRole();
                        value.fetchCashierSettlementReportFirestore(
                          regionId: regionId,
                          singleDate: (value.startSettlementDate == null && value.endSettlementDate == null)
                              ? null
                              : value.selectedToDate,
                          routeNo: value.selectedRoute,
                          staffId: value.selectedStaffId,
                          staffJobRole: value.selectedJobRoll,
                          cashierId: value.selectedCashier?.id,
                          selectedMonth: value.selectedMonth,
                        );
                      } else {
                        print("Region not found: $tab");
                      }
                    }

                    onTabChanged(tab);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: _buildContainerDecoration(
                        context: context, isSelected: isSelected),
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
    });
  }
}



Widget FinanceSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();
  ScrollController verticalScrollCT2 = ScrollController();
  ScrollController horizontalScrollCT = ScrollController();
  ScrollController horizontalScrollCT2 = ScrollController();
  ScrollController horizontalScrollCT3 = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final availableHeight = constraints.maxHeight;
            const headerHeight = 54.0;
            final footerHeight = height / 20;
            const paginationAndMargin = 60.0;
            final tableHeight = (availableHeight - headerHeight - footerHeight - paginationAndMargin).clamp(100.0, double.infinity);

            return Consumer<FinanaceManagerMainProvider>(
              builder: (context, provider, child) {
                // Show loading indicator
                if (provider.hasInitialDataFetch) {
                  return Container(
                    // height: height / 2,
                    width: width,
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(),
                  );
                }

                if (provider.filteredSettlementReport.isEmpty) {
                  return Container(
                    // height: height / 2,
                    width: width,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "No records found",
                          style: GoogleFonts.poppins(
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 80,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                double totalSalesByCard = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCard?.toDouble() ?? 0.0));
                double totalSalesByCredit =
                    provider.filteredSettlementReport.fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCredit?.toDouble() ?? 0.0));
                double totalSalesByCash = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.salesByCash?.toDouble() ?? 0.0));
                double totalCredit = provider.filteredSettlementReport
                    .fold(
                        0.0,
                        (sum, item) =>
                            sum + (item.creditAmount?.toDouble() ?? 0.0));

                return Column(
                  children: [
                    // Horizontal Scroll for Header, Table, and Footer
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      controller: horizontalScrollCT3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Row

                           Container(
                              // padding:
                              //     const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: tableblue,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              height: 54,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width / 20,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text(
                                        "Sl No",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 10,
                                    child: Text(
                                      "Date",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 8,
                                    child: Text(
                                      "Time",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Route",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 9,
                                    child: Text(
                                      "Cashier",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 5.8,
                                    child: Text(
                                      "Staff",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by Card",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Corporate Customer",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by Cash",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Total Sales Amount",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Total Received Amount",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales by Coupon",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Sales By Credit",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Bottle Loss",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Deposit Return",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Coupon Book Sale",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Shortage",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 6,
                                    child: Text(
                                      "Credit",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: width / 5.5,
                                    child: Text(
                                      "Credit Party",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          // Table
                          SizedBox(
                            height: tableHeight,
                            child: SingleChildScrollView(
                              controller: verticalScrollCT,
                              scrollDirection: Axis.vertical,
                              child: SingleChildScrollView(
                                controller: horizontalScrollCT2,
                                scrollDirection: Axis.horizontal,
                                child: Container(
                                  child: Table(
                                    columnWidths: {
                                      0: FixedColumnWidth(width / 20),
                                      1: FixedColumnWidth(width / 10),
                                      2: FixedColumnWidth(width / 8),
                                      3: FixedColumnWidth(width / 9),
                                      4: FixedColumnWidth(width / 9),
                                      5: FixedColumnWidth(width / 5.8),
                                      6: FixedColumnWidth(width / 6),
                                      7: FixedColumnWidth(width / 6),
                                      8: FixedColumnWidth(width / 6),
                                      9: FixedColumnWidth(width / 6),
                                      10: FixedColumnWidth(width / 6),
                                      11: FixedColumnWidth(width / 6),
                                      12: FixedColumnWidth(width / 6),
                                      13: FixedColumnWidth(width / 6),
                                      14: FixedColumnWidth(width / 6),
                                      15: FixedColumnWidth(width / 6),
                                      16: FixedColumnWidth(width / 6),
                                      17: FixedColumnWidth(width / 6),
                                      18: FixedColumnWidth(width / 5.5),

                                    },
                                    children: List.generate(
                                        provider.filteredSettlementReport.length,
                                        (index) {
                                      Color colorRow =
                                          index.isEven ? Colors.white : whiteF4F4;
                                      final settlement =
                                          provider.filteredSettlementReport[index];
                                      return TableRow(
                                        decoration: BoxDecoration(color: colorRow),
                                        children: [
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.only(left: 5),
                                                child: Text(
                                                  (provider.settlementCurrentPageIndex * provider.settlementPageSize + index + 1).toString(),
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.only(left: 5),
                                                child: Consumer<
                                                    FinanaceManagerMainProvider>(
                                                  builder:
                                                      (context, value100, child) {
                                                    return Text(
                                                      settlement.addedDate != null
                                                          ? value100
                                                              .outputDateFormat
                                                              .format(settlement
                                                                  .addedDate!)
                                                          : '',
                                                      style: GoogleFonts.poppins(
                                                        color: black1111,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.addedTime ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.routeNumber
                                                        ?.join(", ") ??
                                                    '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.cashier ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Text(
                                                settlement.staffName ?? '',
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCard ??
                                                                  0)
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCardCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCredit?.toStringAsFixed(2) ??
                                                                  0)
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCreditCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                                      .salesByCash?.toStringAsFixed(2) ??
                                                                  0)
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(8),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCashCount?.toStringAsFixed(0) ??
                                                                0)
                                                            .toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.only(left: 20),
                                                child: Text(
                                               (settlement.totalSalesAmount?? 0).toStringAsFixed(2),
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.only(left: 20),
                                                child: Text(
                                                  (settlement.cashReceived?? 0).toStringAsFixed(2),
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: ((settlement.salesByCouponAmount?? 0).toStringAsFixed(2)),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCouponCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .salesByCredit?? 0).toStringAsFixed(2),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.salesByCreditCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .penalty?? 0).toStringAsFixed(2),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.penaltyCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .depositReturnedAmount?? 0).toStringAsFixed(2),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.depositReturnedCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .couponBookSaleAmount?? 0).toStringAsFixed(2),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.couponBookSaleCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .shortageAmount?? 0).toStringAsFixed(2),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Container(
                                                    width: width / 30,
                                                    height: height / 40,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(5),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        (settlement.shortageCount?? 0).toStringAsFixed(0),
                                                        style: GoogleFonts.poppins(
                                                          color: blue2C3F,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Row(
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: (settlement
                                                              .pendingAmount?.toStringAsFixed(2) ??
                                                              0)
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight: wt500,
                                                            color: black1111,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' AED',
                                                          style: TextStyle(
                                                            fontSize: 9,
                                                            fontWeight: wt500,
                                                            color: grey5454,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          TableCell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              height: height / 15,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.only(left: 20),
                                                child: Text(
                                                  settlement.cashier ?? '',
                                                  style: GoogleFonts.poppins(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                        ],
                                      );
                                    }),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Footer Row
                          Row(
                            children: [
                              Container(
                                width: width / 20,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 10,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 8,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 9,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 9,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 5.8,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: totalSalesByCard.toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' AED',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: totalSalesByCredit.toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' AED',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: totalSalesByCash.toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' AED',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 6,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: totalCredit.toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' AED',
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: wt700,
                                          color: blue2C3F,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: width / 5.5,
                                alignment: Alignment.centerLeft,
                                height: height / 20,
                                color: blueDBF3,
                                child: Text(
                                  "",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (provider.hasInitialDataFetch)
                      const Padding(
                        padding: EdgeInsets.all(4.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    const SizedBox(height: 5),
                    FirestorePaginationWidget(
                      totalDocCount: provider.settlementDocCount,
                      pageSize: provider.settlementPageSize,
                      currentPageIndex: provider.settlementCurrentPageIndex,
                      isLoading: provider.hasInitialDataFetch,
                      callType: '',
                      onPageSelected: (pageIndex, callType) {
                        provider.fetchSettlementReportAtPage(pageIndex);
                      },
                      onPreviousPage: () {
                        provider.fetchSettlementReportAtPage(
                          provider.settlementCurrentPageIndex - 1,
                        );
                      },
                      onNextPage: (callType) {
                        provider.fetchSettlementReportAtPage(
                          provider.settlementCurrentPageIndex + 1,
                        );
                      },
                    ),
                    const SizedBox(height: 5),
                  ],
                );
              },
            );
          },
        ),
      ),
    ),
  );
}

Widget _buildSummaryCard({
  required double width,
  required String label,
  required String value,
}) {
  return Container(
    height: 60,
    width: width / 7.8,
    decoration: BoxDecoration(
      color: blueF3FF,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text_Widget(
          text: label,
          fontSize: 10,
          fontweight: wt400,
          color: grey5454,
        ),
        sizedBoxHT8,
        Text_Widget(
          text: value,
          fontSize: 14,
          fontweight: wt700,
          color: blue3F9D,
        ),
      ],
    ),
  );
}
