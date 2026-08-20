import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/firestore_pagination_widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/financeManagerMainProvider.dart';
import '../Controllers/finance_manager_controllers.dart';
import '../model/modelClass.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
import '../../Admin(web)/widgets/custom_dropdown_widget.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';


// this is for finance manager page
class CreditSettlement extends StatelessWidget {
  CreditSettlement({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
          return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
            String selectedCategory = value.selectedTab;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTabBarForFM(
                        tabs: [
                          "All",
                          ...value2.regionsListForFM
                              .map((region) => region.regionName)
                              .toList()
                        ],
                        onTabChanged: (selectedTab) {},
                      ),
                    ),

                    // sizedBoxWT15,
                    // Center(
                    //   child: InkWell(
                    //     onTap: () {
                    //       value2.creditSettlementReportPDF(context, value2);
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
                        onTap: value2.isDownloadingCreditSettlementExcel
                            ? null
                            : () {
                                value2.creditSettlementReportExcel(context, value2);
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
                                offset: Offset(0, 4),
                                blurRadius: 8,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Center(
                            child: value2.isDownloadingCreditSettlementExcel
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: blue3F9D,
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
                sizedBoxHT15,
                Row(
                  children: [
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Total Credit Amount (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.todayCreditAmountOneDayBack),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8), // spacing between cards
                    // === New Card: Today Credit ===
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Today Credit (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalCreditAmount ?? 0), // ← Change to your actual variable
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Amount Paid (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalReceivedAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Total Credit Balance",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalPendingAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),
                  ],
                ),

                getContentForSelectedCategory(
                    selectedCategory, context, value2.regionsListForFM,value2),

              ],
            );
          });
        });
  }
  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider) {

    if (category == "All") {
      return CreditSettlementReport(context);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredCreditReport.isNotEmpty) {
        return CreditSettlementReport(context);
      } else if (provider.hasInitialDataFetchCredit) {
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




//this is for General Manager page 
class CreditSettlementGM extends StatelessWidget {
  CreditSettlementGM({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<FinanaceManagerMainProvider>(
        builder: (context2, value2, child) {
          return Consumer<FinanceManagerProvider>(builder: (context, value, child) {
            String selectedCategory = value.selectedTab;
            // WidgetsBinding.instance.addPostFrameCallback((_) {
            //   if (!value2.hasInitialDataFetchCredit &&
            //       value2.filteredCreditReport.isEmpty) {
            //     value2.fetchCreditSettlementReportFirestore(
            //       regionId: '',
            //       singleDate: DateTime.now(),
            //       routeNo: '',
            //       staffId: '',
            //       staffJobRole: '',
            //       cashierId: '',
            //       selectedMonth: null,
            //     );
            //     value2.getRoutesByRegion(context, "All");
            //     value2.fetchCashiersByJobRole();
            //   }
            // });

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
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                                color: whiteFFFF,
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
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(color: grey9B9B),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: grey9B9B),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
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
                                    financePro.selectedStaff = null;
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
                      Expanded(
                        child: Consumer<FinanaceManagerMainProvider>(
                            builder: (context1,financePro,_) {
                              return SizedBox(
                                width: 165,
                                height: 50,
                                child: CustomDropdownWidget(
                                  title: '',
                                  showTitle: false,
                                  borderColor: grey9B9B,
                                  borderRadius: 30,
                                  width: 250,
                                  label: 'Select Cashier',
                                  textColor: grey5454,
                                  fontSize: 14,
                                  fontWeight: wt400,
                                  selectedValue: financePro.selectedCashier?.name,
                                  items: financePro.cashierModelList.map((e) => e.name)
                                      .toList(),
                                  onChanged: (val) async {
                                    final cashier = financePro.cashierModelList
                                        .firstWhere((e) => e.name == val);
                                    financePro.setSelectedCashier(cashier);
                                  },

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
                            return MonthDropdown(
                              selectedMonth: financePro.selectedMonth,
                              onChanged: (DateTime? month) {
                                financePro.setSelectedMonth(month);
                              },
                            );
                          },
                        ),
                      ),
                      sizedBoxWT15,
                      Consumer<FinanaceManagerMainProvider>(
                          builder: (context1, financePro, _) {
                            return GestureDetector(
                              onTap: () {
                                financePro.fetchCreditSettlementReportFirestore(
                                  regionId: financePro.selectedRegionId,
                                  singleDate: (financePro.startSettlementDate == null && financePro.endSettlementDate == null)
                                      ? null
                                      : financePro.selectedToDate,
                                  routeNo: financePro.selectedRoute,
                                  staffId: financePro.selectedStaffId,
                                  staffJobRole: financePro.selectedJobRoll,
                                  cashierId: financePro.selectedCashier?.id,
                                  selectedMonth: financePro.selectedMonth,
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
                                print("Reset button clicked");
                                financePro.getRoutesByRegion(context,"All");
                                financePro.setSelectedRoute("");
                                financePro.setSelectedRegion("All","All");
                                financeManagePro.selectTab("All");
                                financePro.refreshSettlement();
                                financePro.clearDateFilter();
                                financePro.fetchCreditSettlementReportFirestore(
                                  regionId: "All",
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
                    Expanded(
                      child: CustomTabBarForFM(
                        tabs: [
                          "All",
                          ...value2.regionsListForFM
                              .map((region) => region.regionName)
                              .toList()
                        ],
                        onTabChanged: (selectedTab) {},
                      ),
                    ),

                    // sizedBoxWT15,
                    // Center(
                    //   child: InkWell(
                    //     onTap: () {
                    //       value2.creditSettlementReportPDF(context, value2);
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
                        onTap: value2.isDownloadingCreditSettlementExcel
                            ? null
                            : () {
                                value2.creditSettlementReportExcel(context, value2);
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
                                offset: Offset(0, 4),
                                blurRadius: 8,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Center(
                            child: value2.isDownloadingCreditSettlementExcel
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: blue3F9D,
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
                sizedBoxHT15,
                Row(
                  children: [
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Total Credit Amount (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.todayCreditAmountOneDayBack),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8), // spacing between cards
                    // === New Card: Today Credit ===
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Today Credit (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalCreditAmount ?? 0), // ← Change to your actual variable
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),
                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Amount Paid (AED)",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalReceivedAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    Container(
                      height: 60,
                      width: width / 7.8,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: "Total Credit Balance",
                            fontSize: 10,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: NumberFormat("#,##0.00")
                                .format(value2.totalPendingAmount),
                            fontSize: 14,
                            fontweight: wt700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),
                  ],
                ),

                getContentForSelectedCategory(
                    selectedCategory, context, value2.regionsListForFM,value2),

              ],
            );
          });
        });
  }
  Widget getContentForSelectedCategory(String category, BuildContext context,
      List<RegionModelForFc> regionsList, FinanaceManagerMainProvider provider) {

    if (category == "All") {
      return CreditSettlementReport(context);
    }

    bool regionExists = regionsList.any((region) => region.regionName == category);

    if (regionExists) {
      if (provider.filteredCreditReport.isNotEmpty) {
        return CreditSettlementReport(context);
      } else if (provider.hasInitialDataFetchCredit) {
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
                      onTap: () async{
                        value.clearCreditSettlementReportSearch();
                        tabProvider.selectTab(tab);

                        if (tab == "All") {
                          await value.setSelectedRegion("All", "All");
                          value.getRoutesByRegion(context, "All");
                          value.fetchCashiersByJobRole();
                          value.fetchCreditSettlementReportFirestore(
                            regionId: "All",
                            singleDate: (value.startSettlementDate == null && value.endSettlementDate == null)
                                ? null
                                : value.selectedToDate,
                            routeNo: value.selectedRoute,
                            staffJobRole: value.selectedJobRoll,
                            staffId: value.selectedStaffId,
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
                            value.fetchCreditSettlementReportFirestore(
                              regionId: regionId,
                              singleDate: (value.startSettlementDate == null && value.endSettlementDate == null)
                                ? null
                                : value.selectedToDate,
                              routeNo: value.selectedRoute,
                              staffJobRole: value.selectedJobRoll,
                              staffId: value.selectedStaffId,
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

Widget CreditSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();
  ScrollController horizontalScrollCT = ScrollController();
  ScrollController horizontalScrollCT2 = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final availableHeight = constraints.maxHeight;
            final headerHeight = 54.0;
            final paginationAndMargin = 60.0;
            final tableHeight = (availableHeight - headerHeight - paginationAndMargin).clamp(100.0, double.infinity);

            return Consumer<FinanaceManagerMainProvider>(
              builder: (context, provider, child) {
                // Show loading indicator
                if (provider.hasInitialDataFetchCredit) {
                    return Container(
                      height: height / 2,
                      width: width,
                      alignment: Alignment.center,
                      child: const CircularProgressIndicator(),
                    );
                  }

                  if (provider.creditSettlementReportList.isEmpty) {
                    return Container(
                      height: height / 2,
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
                  return SingleChildScrollView(
                    controller: horizontalScrollCT,
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      children: [
                        // Horizontal Scroll for Header, Table, and Footer
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Row
                            Container(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 10),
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
                                    child: Text(
                                      "Sl No",
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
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
                                      "Cashier",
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
                                      "Credit Amount",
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
                                      "Amount Paid",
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
                                      "Credit Balance",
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
                            Consumer<FinanaceManagerMainProvider>(
                              builder: (context2,value2,child) {
                                return value2.filteredCreditReport.isEmpty?
                                Text(
                                  "No data available",
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey[600],
                                  ),
                                ):
                                  Container(
                                    height: tableHeight,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      controller: verticalScrollCT,
                                      child: Table(
                                        columnWidths: {
                                          0: FixedColumnWidth(width / 20),  // Sl No
                                          1: FixedColumnWidth(width / 10),  // Date
                                          2: FixedColumnWidth(width / 8),   // Time
                                          3: FixedColumnWidth(width / 9),   // Cashier
                                          4: FixedColumnWidth(width / 9),   // Route
                                          5: FixedColumnWidth(width / 5.8), // Staff
                                          6: FixedColumnWidth(width / 6),   // Credit Amount
                                          7: FixedColumnWidth(width / 6),   // Amount Paid
                                          8: FixedColumnWidth(width / 6),   // Credit Balance
                                        },
                                        children: List.generate(
                                            provider.filteredCreditReport.length,
                                                (index) {
                                              Color colorRow =
                                              index.isEven ? Colors.white : whiteF4F4;
                                              final settlement =
                                              provider.filteredCreditReport[index];
                                              return TableRow(
                                                decoration: BoxDecoration(color: colorRow),
                                                children: [
                                                  // Sl No
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.center,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding:
                                                        const EdgeInsets.only(left: 2),
                                                        child: Text(
                                                          (provider.creditCurrentPageIndex * provider.creditPageSize + index + 1).toString(),
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Date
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
                                                                  settlement.addedByDate != null
                                                                      ? value100
                                                                      .outputDateFormat
                                                                      .format(settlement
                                                                      .addedByDate!)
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
                                                  // Time
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Text(
                                                          settlement.addedByDate != null
                                                              ? DateFormat.jm().format(settlement.addedByDate!)
                                                              : '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Cashier
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                                        child: Text(
                                                          settlement.addedByName ?? '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Route
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 15),
                                                        child: Text(
                                                          settlement.staffRoute
                                                            ??
                                                              '',
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Staff
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 9),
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
                                                  ),
                                                  // Credit Amount
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 14),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .totalCredit?.toStringAsFixed(2)??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Amount Paid
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .receivedAmount ??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  // Credit Balance
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12),
                                                        child: RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (settlement
                                                                    .pendingAmount?.toStringAsFixed(2) ??
                                                                    0)
                                                                    .toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ' AED',
                                                                style: GoogleFonts.poppins(
                                                                  color: black1111,
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ],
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
                                  );
                              }
                            ),
                            // Footer Row

                          ],
                        ),
                        if (provider.hasInitialDataFetchCredit)
                          const Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        const SizedBox(height: 5),
                        FirestorePaginationWidget(
                          totalDocCount: provider.creditDocCount,
                          pageSize: provider.creditPageSize,
                          currentPageIndex: provider.creditCurrentPageIndex,
                          isLoading: provider.hasInitialDataFetchCredit,
                          callType: '',
                          onPageSelected: (pageIndex, callType) {
                            provider.fetchCreditSettlementReportAtPage(pageIndex);
                          },
                          onPreviousPage: () {
                            provider.fetchCreditSettlementReportAtPage(
                              provider.creditCurrentPageIndex - 1,
                            );
                          },
                          onNextPage: (callType) {
                            provider.fetchCreditSettlementReportAtPage(
                              provider.creditCurrentPageIndex + 1,
                            );
                          },
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
}