import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/fm_profile_provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customer_detail_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customers_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/payment_history.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/dashboardSection.dart';

import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/sideBar.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/head_cashiers_info.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/widgets/corporateCustomerDetailScreenHC.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/widgets/custom_dropdown_widget.dart';
import '../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../Cashier(Web)/Views/coupon_book_sale_details_for_cashier.dart';
import '../../../Cashier(Web)/Views/coupon_book_sale_for_cashier.dart';
import '../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../Cashier(Web)/Views/sales_by_creditCustomers.dart';
import '../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../Controllers/finance_manager_controllers.dart';
import '../../Controllers/loginScreenController.dart';
import '../credit_settlement.dart';
import '../finance_credit_sheet.dart';
import '../finance_routes.dart';
import '../finance_settlement_report.dart';
import '../head_cashiers/widgets/couponBookDetailScreenHC.dart';
import '../profile/fm_profile_screen.dart';
import '../loginScreen/loginScreenForFM.dart';

const String financeManagerVersion = "1";

class DashboardScreenForFinanceManager extends StatelessWidget {
  final String? staffName;
  final String? jobRole;
  final String? staffId;
  DashboardScreenForFinanceManager(
      {this.staffName, this.jobRole, this.staffId});

  Widget _buildSidebarImage(String imageStr) {
    if (imageStr.isNotEmpty) {
      String finalUrl = imageStr;
      if (kIsWeb && finalUrl.startsWith('http') && !finalUrl.contains('cors-anywhere')) {
        finalUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$finalUrl';
      }
      return SizedBox(
        width: 40,
        height: 40,
        child: ClipOval(
          child: Image.network(
            finalUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/person.png'),
            ),
          ),
        ),
      );
    }
    return const CircleAvatar(
      radius: 20,
      backgroundColor: Colors.white,
      backgroundImage: AssetImage('assets/person.png'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> sections = [
      const Dashboardsection(),
      // HeadCashiersHome(),
      FinanceRoutes(),
      FinanceSettlementTab(),
      CreditSettlement(),
      CorporateCustomersScreen(
        staffId: staffId ?? '',
        jobRole: jobRole ?? '',
      ),
      const FinanceCreditSheet(),
    ];
    final sidebarProvider = Provider.of<DashboardScreenProvider>(context);

    return ChangeNotifierProvider<FMProfileProvider>(
      create: (context) => FMProfileProvider()
        ..fetchProfile(
          context: context,
          staffName: staffName,
          staffId: staffId,
        ),
      child: Consumer<FinanaceManagerMainProvider>(
        builder: (context1, value, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Consumer<FMProfileProvider>(
                        builder: (context, profileProvider, child) {
                          final profile = profileProvider.profileModel;
                          final name = (profile != null && profile.displayName.isNotEmpty)
                              ? profile.displayName
                              : (profile?.fullName.isNotEmpty == true
                                  ? profile!.fullName
                                  : (staffName ?? 'Finance Manager'));
                          final designation =
                              (profile != null && profile.designation.isNotEmpty)
                                  ? profile.designation
                                  : 'Finance Manager';
                          final imageStr = profile?.imageStr ?? '';

                          return InkWell(
                            onTap: () {
                              sidebarProvider.setSelectedIndex(30, context);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: sidebarProvider.selectedIndex == 30
                                    ? blueF3FF
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: sidebarProvider.selectedIndex == 30
                                    ? Border.all(color: blue3F9D.withOpacity(0.4))
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  _buildSidebarImage(imageStr),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: name,
                                        fontSize: font14,
                                        color: blue3F9D,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: designation,
                                        fontSize: font14,
                                        color: grey5454,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT10,
                      FutureBuilder<DataSnapshot>(
                        future: FirebaseDatabase.instance
                            .ref()
                            .child("0")
                            .child("FN_MANAGER_VERSION")
                            .get(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                                  ConnectionState.done &&
                              snapshot.hasData &&
                              snapshot.data!.value != null) {
                            final serverVersion =
                                snapshot.data!.value.toString();

                            if (serverVersion != financeManagerVersion) {
                              return PulsingUpdateBadge(
                                currentVersion: financeManagerVersion,
                                latestVersion: serverVersion,
                              );
                            }
                          }

                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: blueF3FF.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: blue3F9D.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Text_Widget(
                              text: "Version: $financeManagerVersion",
                              fontSize: font9,
                              fontweight: wt700,
                              color: blue3F9D,
                            ),
                          );
                        },
                      )
                    ],
                  ),
                  const Spacer(),
                  if (sidebarProvider.selectedIndex != 0 &&
                      sidebarProvider.selectedIndex != 2 &&
                      sidebarProvider.selectedIndex != 3 &&
                      sidebarProvider.selectedIndex != 5) ...[
                    Container(
                      width: 300,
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
                        controller: sidebarProvider.getSearchController(
                            sidebarProvider, value),
                        enabled: sidebarProvider
                            .isSearchEnabled(sidebarProvider.selectedIndex),
                        onChanged: (query) {
                          value.clearDateFilter();
                          value.clearSettlementDateFilter();
                          sidebarProvider.handleSearch(
                              sidebarProvider.selectedIndex, query, value);
                        },
                        decoration: InputDecoration(
                          hintText: sidebarProvider
                              .getHintText(sidebarProvider.selectedIndex),
                          prefixIcon: Icon(
                            Icons.search,
                            color: sidebarProvider.isSearchEnabled(
                                    sidebarProvider.selectedIndex)
                                ? Colors.grey[600]
                                : Colors.grey[400],
                          ),
                          suffixIcon: sidebarProvider.shouldShowClearButton(
                                  sidebarProvider.selectedIndex, value)
                              ? IconButton(
                                  icon: const Icon(Icons.clear, size: 18),
                                  onPressed: () {
                                    sidebarProvider.handleClearSearch(
                                        sidebarProvider.selectedIndex, value);
                                  },
                                )
                              : null,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide(color: grey5454),
                            borderRadius: BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: grey5454),
                            borderRadius: BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey[300]!),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(30.0),
                            ),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0)),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 10),
                  if (sidebarProvider.selectedIndex == 2) ...[
                    Consumer<FinanaceManagerMainProvider>(
                      builder: (context, financePro, _) {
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
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 14,
                              ),
                              hintText: 'Select Date',
                              hintStyle: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              prefixIcon: const Icon(
                                Icons.calendar_today,
                                color: Colors.grey,
                                size: 16,
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                              suffixIcon: financePro.startSettlementDate != null ||
                                      (financePro.toDateController.text.isNotEmpty &&
                                          financePro.toDateController.text !=
                                              "Filter by Date") ||
                                      financePro.selectedToDate != null
                                  ? IconButton(
                                      icon: const Icon(Icons.clear, size: 16),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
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
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                          options: financePro.getRoutesByRegion(
                              context, financePro.selectedCityRegion),
                          onSelected: (String? selection) {
                            if (selection != null) {
                              financePro.setSelectedRoute(selection);
                              print('Selected Route: $selection');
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
                    }),
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                    }),
                    sizedBoxWT15,

                    Consumer<FinanaceManagerMainProvider>(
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

                                debugPrint(
                                    "Selected Staff: ${staff.name} | ID: ${staff.id}");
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
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                          items: financePro.cashierModelList
                              .map((e) => e.name)
                              .toList(),
                          onChanged: (val) async {
                            final cashier = financePro.cashierModelList
                                .firstWhere((e) => e.name == val);
                            financePro.setSelectedCashier(cashier);
                          },
                          showShadow: true,
                        ),
                      );
                    }),

                    // sizedBoxWT15,
                    // Consumer<FinanaceManagerMainProvider>(
                    //   builder: (context, financePro, _) {
                    //     return MonthDropdown(
                    //       selectedMonth: financePro.selectedMonth,
                    //       onChanged: (DateTime? month) {
                    //         financePro.setSelectedMonth(month);
                    //       },
                    //     );
                    //   },
                    // ),

                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
                      return GestureDetector(
                        onTap: () {
                          financePro.fetchCashierSettlementReportFirestore(
                            regionId: financePro.selectedRegionId,
                            singleDate: (financePro.startSettlementDate == null &&
                                    financePro.endSettlementDate == null)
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: whiteFFFF),
                            ],
                          ),
                        ),
                      );
                    }),
                    sizedBoxWT15,
                    Consumer2<FinanaceManagerMainProvider,
                            FinanceManagerProvider>(
                        builder: (context1, financePro, financeManagePro, _) {
                      return InkWell(
                        onTap: () {
                          financePro.getRoutesByRegion(context, "All");
                          financePro.setSelectedRoute("");
                          financePro.setSelectedRegion("All", "All");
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
                    // Row(
                    //   children: [
                    //     Container(
                    //       width: 150,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.all(
                    //           Radius.circular(30.0),
                    //         ),
                    //         color: whiteFFFF,
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.grey.withOpacity(0.5),
                    //             spreadRadius: 1,
                    //             blurRadius: 2,
                    //             offset: Offset(0, 1),
                    //           ),
                    //         ],
                    //       ),
                    //       child: TextField(
                    //         controller: value.toDateController,
                    //         readOnly: true,
                    //         onTap: () {
                    //           value.selectToDate(context);
                    //           value.clearSettlementSearch();
                    //           value.clearSearch();
                    //         },
                    //         decoration: InputDecoration(
                    //           hintText: 'Select Date',
                    //           prefixIcon: Icon(
                    //             Icons.calendar_today,
                    //             color: Colors.grey[600],
                    //             size: 18,
                    //           ),
                    //           suffixIcon: value.selectedToDate != null
                    //               ? IconButton(
                    //             icon: Icon(Icons.clear, size: 16),
                    //             onPressed: () {
                    //               value.clearDateFilter();
                    //             },
                    //           )
                    //               : null,
                    //           border: OutlineInputBorder(
                    //             borderSide: BorderSide(color: grey5454),
                    //             borderRadius: BorderRadius.all(
                    //               Radius.circular(30.0),
                    //             ),
                    //           ),
                    //           enabledBorder: OutlineInputBorder(
                    //             borderSide: BorderSide(color: grey5454),
                    //             borderRadius: BorderRadius.all(
                    //               Radius.circular(30.0),
                    //             ),
                    //           ),
                    //           focusedBorder: OutlineInputBorder(
                    //             borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT15,
                    //     Center(
                    //       child: InkWell(
                    //         onTap: () {
                    //           value.downloadRouteReportPDF(context, value);
                    //         },
                    //         child: Container(
                    //           width: 44,
                    //           height: 44,
                    //           decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius: BorderRadius.circular(8),
                    //             boxShadow: [
                    //               BoxShadow(
                    //                 color: Colors.black.withOpacity(0.2),
                    //                 offset: Offset(0, 4),
                    //                 blurRadius: 8,
                    //                 spreadRadius: 0,
                    //               ),
                    //             ],
                    //           ),
                    //           child: Center(
                    //               child: Image.asset(
                    //                 "assets/images/vscode-icons_file-type-pdf2.png",
                    //                 scale: 4,
                    //               )),
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT10,
                    //     Center(
                    //       child: InkWell(
                    //         onTap: () {
                    //           value.downloadRouteReportExcel(context, value);
                    //         },
                    //         child: Container(
                    //           width: 44,
                    //           height: 44,
                    //           decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius: BorderRadius.circular(8),
                    //             boxShadow: [
                    //               BoxShadow(
                    //                 color: Colors.black.withOpacity(0.2),
                    //                 offset: Offset(0, 4),
                    //                 blurRadius: 8,
                    //                 spreadRadius: 0,
                    //               ),
                    //             ],
                    //           ),
                    //           child: Center(
                    //               child: Image.asset(
                    //                 "assets/images/vscode-icons_file-type-excel.png",
                    //                 scale: 4,
                    //               )),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                  if (sidebarProvider.selectedIndex == 3) ...[
                    Consumer<FinanaceManagerMainProvider>(
                      builder: (context, financePro, _) {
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
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Colors.grey[700],
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 14,
                              ),
                              hintText: 'Select Date',
                              hintStyle: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                              prefixIcon: const Icon(
                                Icons.calendar_today,
                                color: Colors.grey,
                                size: 16,
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                              suffixIcon: financePro.startSettlementDate != null ||
                                      (financePro.toDateController.text.isNotEmpty &&
                                          financePro.toDateController.text !=
                                              "Filter by Date") ||
                                      financePro.selectedToDate != null
                                  ? IconButton(
                                      icon: const Icon(Icons.clear, size: 16),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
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
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                          options: financePro.getRoutesByRegion(
                              context, financePro.selectedCityRegion),
                          onSelected: (String? selection) {
                            if (selection != null) {
                              financePro.setSelectedRoute(selection);
                              print('Selected Route: $selection');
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
                    }),
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                    }),
                    sizedBoxWT15,

                    Consumer<FinanaceManagerMainProvider>(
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

                                debugPrint(
                                    "Selected Staff: ${staff.name} | ID: ${staff.id}");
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
                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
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
                          items: financePro.cashierModelList
                              .map((e) => e.name)
                              .toList(),
                          onChanged: (val) async {
                            final cashier = financePro.cashierModelList
                                .firstWhere((e) => e.name == val);
                            financePro.setSelectedCashier(cashier);
                          },
                          showShadow: true,
                        ),
                      );
                    }),

                    // sizedBoxWT15,
                    // Consumer<FinanaceManagerMainProvider>(
                    //   builder: (context, financePro, _) {
                    //     return MonthDropdown(
                    //       selectedMonth: financePro.selectedMonth,
                    //       onChanged: (DateTime? month) {
                    //         financePro.setSelectedMonth(month);
                    //       },
                    //     );
                    //   },
                    // ),

                    sizedBoxWT15,
                    Consumer<FinanaceManagerMainProvider>(
                        builder: (context1, financePro, _) {
                      return GestureDetector(
                        onTap: () {
                          financePro.fetchCreditSettlementReportFirestore(
                            regionId: financePro.selectedRegionId,
                            singleDate: (financePro.startSettlementDate == null &&
                                    financePro.endSettlementDate == null)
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: whiteFFFF),
                            ],
                          ),
                        ),
                      );
                    }),
                    sizedBoxWT15,
                    Consumer2<FinanaceManagerMainProvider,
                            FinanceManagerProvider>(
                        builder: (context1, financePro, financeManagePro, _) {
                      return InkWell(
                        onTap: () {
                          financePro.getRoutesByRegion(context, "All");
                          financePro.setSelectedRoute("");
                          financePro.setSelectedRegion("All", "All");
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
                    // Row(
                    //   children: [
                    //     // Single Date Container (like index 2)
                    //     Container(
                    //       width: 150,
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    //         color: whiteFFFF,
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.grey.withOpacity(0.5),
                    //             spreadRadius: 1,
                    //             blurRadius: 2,
                    //             offset: Offset(0, 1),
                    //           ),
                    //         ],
                    //       ),
                    //       child: TextField(
                    //         controller: value.settlementDateController, // Changed name
                    //         readOnly: true,
                    //         onTap: () {
                    //           value.selectSettlementDate(context); // Changed method name
                    //           value.clearSettlementSearch();
                    //         },
                    //         decoration: InputDecoration(
                    //           hintText: 'Select Date',
                    //           prefixIcon: Icon(
                    //             Icons.calendar_today,
                    //             color: Colors.grey[600],
                    //             size: 18,
                    //           ),
                    //           suffixIcon: value.selectedSettlementDate != null
                    //               ? IconButton(
                    //             icon: Icon(Icons.clear, size: 16),
                    //             onPressed: () {
                    //               value.selectedSettlementDate = null;
                    //               value.settlementDateController.clear();
                    //               value.filterSettlementByDate(); // Changed method name
                    //             },
                    //           )
                    //               : null,
                    //           border: OutlineInputBorder(
                    //             borderSide: BorderSide(color: grey5454),
                    //             borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    //           ),
                    //           enabledBorder: OutlineInputBorder(
                    //             borderSide: BorderSide(color: grey5454),
                    //             borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    //           ),
                    //           focusedBorder: OutlineInputBorder(
                    //             borderRadius: BorderRadius.all(Radius.circular(30.0)),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                  if (sidebarProvider.selectedIndex == 4) ...[
                    Row(
                      children: [
                        // Credit Settlement Date Container
                        Container(
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(30.0)),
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
                            controller: value.creditCustomerDateController,
                            readOnly: true,
                            onTap: () {
                              print("fegetrherht ");

                              value.selectCreditCustomerDate(context);
                              value.clearCreditSettlementSearch();
                            },
                            decoration: InputDecoration(
                              hintText: 'Select Date',
                              prefixIcon: Icon(
                                Icons.calendar_today,
                                color: Colors.grey[600],
                                size: 18,
                              ),
                              suffixIcon:
                                  value.selectedCreditCustomerDate != null
                                      ? IconButton(
                                          icon: const Icon(Icons.clear, size: 16),
                                          onPressed: () {
                                            value.clearCreditCustomerDateFilter(
                                                context);
                                          },
                                        )
                                      : null,
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (sidebarProvider.selectedIndex == 4) ...[StatusDropDown()],
                  // SizedBox(width: 10),
                ],
              ),
              sizedBoxHT10,
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Sidebar(),
                    sizedBoxWT10,
                    // Main Content
                    Expanded(
                      child: sidebarProvider.showSalesByCard == true &&
                              sidebarProvider.selectedIndex == 0
                          ? BottleLossForCashier(fromWhere: 'FINANCE')

                          /// bottle lose
                          : sidebarProvider.showSalesByCash == true &&
                                  sidebarProvider.selectedIndex == 0
                              ? SalesByCashForCashier(
                                  fromWhere: "FINANCE",
                                )

                              /// salesBy cash
                              : sidebarProvider.showSalesByCreditDetailScreen == true &&
                                      sidebarProvider.selectedIndex == 0
                                  ? SalesByCreditCutomersForCashier(
                                      fromWhere: 'FINANCE')

                                  /// credit sale
                                  : sidebarProvider.showSalesByOnlineCouponDetailScreen == true &&
                                          sidebarProvider.selectedIndex == 0
                                      ? CorporateCustomersForCashier(
                                          fromWhere: 'FINANCE')
                                      : sidebarProvider.showCompanyAdjustmentDetailScreen == true &&
                                              sidebarProvider.selectedIndex == 0
                                          ? CouponSaleForCashier(
                                              fromWhere: 'FINANCE',
                                            )

                                          /// coupon sale
                                          : sidebarProvider.showPenaltyDetailScreen == true &&
                                                  sidebarProvider.selectedIndex ==
                                                      0
                                              ? shortageExcess(
                                                  fromWhere: 'FINANCE',
                                                  dataType: 'Shortage')

                                              /// shortage
                                              : sidebarProvider.showSalesByOfflineCouponDetailScreen ==
                                                          true &&
                                                      sidebarProvider.selectedIndex ==
                                                          0
                                                  ? SalesByCardForCashier(
                                                      fromWhere: "FINANCE",
                                                    )

                                                  /// salesBy card
                                                  : sidebarProvider.showCorporateCustomersDetailScreen ==
                                                              true &&
                                                          sidebarProvider.selectedIndex ==
                                                              0
                                                      ? DepositReturn(
                                                          fromWhere: 'FINANCE')

                                                      /// depositReturn
                                                      : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                                  true &&
                                                              sidebarProvider.selectedIndex ==
                                                                  0
                                                          ? MaintenanceChargeDetailScreen()
                                                          : sidebarProvider.showCouponBookSaleDetailScreen ==
                                                                      true &&
                                                                  sidebarProvider.selectedIndex == 0
                                                              ? const CouponBookSaleForCashier(
                                                                  fromWhere:
                                                                      'FINANCE',
                                                                )

                                                              /// coupon book sale
                                                              : sidebarProvider.showCouponBookSaleDetailScreenFM == true && sidebarProvider.selectedIndex == 1
                                                                  ? const CouponBookSaleForCashier(
                                                                      fromWhere:
                                                                          'FINANCE',
                                                                    )

                                                                  /// coupon book sale
                                                                  : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                      ? TotalSalesAmountForCashier(
                                                                          fromWhere:
                                                                              'FINANCE',
                                                                        )

                                                                      /// total sale amount
                                                                      : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                                          ? TotalReceivedAmountForCashier(
                                                                              fromWhere: "FINANCE",
                                                                            )

                                                                          /// total received amount
                                                                          : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 4
                                                                              ? PaymentHistory(
                                                                                  customer: sidebarProvider.selectedStaffForPaymentHisto!,
                                                                                )
                                                                              : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 4
                                                                                  ? CorporateCustomer2DetailScreenFinanace(
                                                                                      customer: sidebarProvider.customer!,
                                                                                      staffId: sidebarProvider.selectedStaffId!,
                                                                                      staffJobRole: sidebarProvider.selectedJobRole!,
                                                                                    )
                                                                                  : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 1
                                                                                      ? TotalSalesAmountForCashier(
                                                                                          fromWhere: 'FINANCE',
                                                                                        )

                                                                                      /// total sale amount
                                                                                      : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 1
                                                                                          ? TotalReceivedAmountForCashier(
                                                                                              fromWhere: "FINANCE",
                                                                                            )
                                                                                          : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 1
                                                                                              ? SalesByCardForCashier(
                                                                                                  fromWhere: "FINANCE",
                                                                                                )
                                                                                              : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 1
                                                                                                  ? SalesByCashForCashier(
                                                                                                      fromWhere: "FINANCE",
                                                                                                    )
                                                                                                  : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                      ? SalesByCreditCutomersForCashier(fromWhere: 'FINANCE')

                                                                                                      /// credit sale
                                                                                                      : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                          ? CouponSaleForCashier(
                                                                                                              fromWhere: 'FINANCE',
                                                                                                            )
                                                                                                          : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                              ? CorporateCustomersForCashier(fromWhere: 'FINANCE')
                                                                                                              : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                  ? BottleLossForCashier(fromWhere: 'FINANCE')
                                                                                                                  : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                      ? DepositReturn(fromWhere: 'FINANCE')
                                                                                                                      : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                          ? CorporateCustomerDetailScreenHC()
                                                                                                                          : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                              ? shortageExcess(fromWhere: 'FINANCE', dataType: 'Shortage')
                                                                                                                              : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                                                                                                  ? CouponBookSaleDetailScreenHC()
                                                                                                                                  : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 1
                                                                                                                                      ? HeadCashiersDetailsScreen(
                                                                                                                                          staff: sidebarProvider.selectedStaff!,
                                                                                                                                        )
                                                                                                                                      : sidebarProvider.selectedIndex == 30
                                                                                                                                          ? FMProfileScreen(
                                                                                                                                              staffName: staffName,
                                                                                                                                              staffId: staffId,
                                                                                                                                            )
                                                                                                                                          : (sidebarProvider.selectedIndex < sections.length
                                                                                                                                              ? sections[sidebarProvider.selectedIndex]
                                                                                                                                              : sections[0]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
);
  }
}

// Sidebar Widget

// Sidebar Item Widget

// Filter Buttons Widget

// Sale Amount Cards Widget

// Amount Card Widget

// Stats Grid Widget

// Stat Card Widget

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: const DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: const Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: const Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: const TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: const Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        const CouponCard(couponCode: '375', count: '180'),
        const CouponCard(couponCode: '380', count: '180'),
        const CouponCard(couponCode: '385', count: '180'),
        const CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}

class AnimatedMenuButton extends StatefulWidget {
  const AnimatedMenuButton({super.key});

  @override
  State<AnimatedMenuButton> createState() => _AnimatedMenuButtonState();
}

class _AnimatedMenuButtonState extends State<AnimatedMenuButton> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          AnimatedPositioned(
            top: 6 + selectedIndex * 70,
            duration: const Duration(
              milliseconds: 500,
            ),
            curve: Curves.elasticOut,
            child: Container(
              height: 56,
              width: 250,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepPurpleAccent),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NavigationItem(
                isSelected: selectedIndex == 0,
                onClick: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 1,
                onClick: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 2,
                onClick: () {
                  setState(() {
                    selectedIndex = 2;
                  });
                },
              )
            ],
          )
        ],
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  final bool isSelected;
  final Function()? onClick;

  const NavigationItem({super.key, this.isSelected = false, this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: onClick,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 50,
          width: MediaQuery.of(context).size.width,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder(
                  tween: ColorTween(
                    begin: isSelected ? Colors.grey : Colors.white,
                    end: isSelected ? Colors.white : Colors.grey,
                  ),
                  duration: const Duration(milliseconds: 100),
                  builder: (context, value, _) => Icon(
                        Icons.account_balance_outlined,
                        color: value as Color,
                      )),
              const SizedBox(
                width: 16,
              ),

              /// Same Following
              Expanded(
                child: TweenAnimationBuilder(
                    tween: ColorTween(
                      begin: isSelected ? Colors.grey : Colors.white,
                      end: isSelected ? Colors.white : Colors.grey,
                    ),
                    duration: const Duration(milliseconds: 100),
                    builder: (context, value, _) => Text(
                          "Navigation Item",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: value as Color),
                        )),
              )
            ],
          ),
        ),
      ),
    );
  }
}

void showProfileDialog2(BuildContext context, String name, String phone) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Stack(
        children: [
          Container(
            width: 300,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Text_Widget(
                  text: name,
                  fontSize: 20,
                  fontweight: wt600,
                  color: black3333,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text_Widget(
                  text: phone,
                  fontSize: 16,
                  color: grey6666,
                  fontweight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                SecondaryButton_Widget(
                  text: "Logout",
                  onPressed: () async {
                    LoginScreenProviderFM log =
                        Provider.of<LoginScreenProviderFM>(context,
                            listen: false);
                    LoginScreenProviderFM authCashier =
                        Provider.of<LoginScreenProviderFM>(context,
                            listen: false);
                    // authCashier.stopLoading();
                    authCashier.mobileController.clear();
                    authCashier.otpController.clear();
                    // authCashier.notifyOtpSendValue(false);
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.clear();

                    // Navigate back to login screen
                    pushAndRemoveUntil(const LoginScreenForFM(), context);
                  },
                  borderColor: whiteFFFF,
                  textColor: red3B30,
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.black87),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    ),
  );
}

class StatusDropDown extends StatelessWidget {
  final List<String> items = ['All', 'Paid', 'Unpaid'];

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanaceManagerMainProvider>(
      builder: (context, provider, child) {
        return Center(
          child: Container(
            width: 150,
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
              border: Border.all(color: Colors.black, width: .7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                focusColor: Colors.white,
                value: provider.selectedPaymentFilter,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.black,
                ),
                style:
                    const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
                onChanged: (String? newValue) {
                  provider.filterByPaymentStatus(newValue!);
                },
                items: items.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class MonthDropdown extends StatelessWidget {
  final DateTime? selectedMonth;
  final Function(DateTime?) onChanged;

  MonthDropdown({
    required this.selectedMonth,
    required this.onChanged,
  });

  // Generate last 3 years of months (36 months)
  List<Map<String, dynamic>> getMonthList() {
    List<Map<String, dynamic>> months = [];

    DateTime now = DateTime.now();

    for (int i = 0; i < 12; i++) {
      DateTime date = DateTime(now.year, now.month - i, 1);
      months.add({
        "label": "${_monthName(date.month)} ${date.year}",
        "value": date,
      });
    }
    return months;
  }

  String _monthName(int month) {
    const names = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return names[month];
  }

  @override
  Widget build(BuildContext context) {
    final months = getMonthList();

    return SizedBox(
      width: 160,
      height: 50,
      child: CustomDropdownWidget(
        title: '',
        showTitle: false,
        borderColor: grey9B9B,
        borderRadius: 30,
        width: 250,
        label: 'Select Month',
        textColor: grey5454,
        fontSize: 14,
        fontWeight: wt400,

        // selected value
        selectedValue: selectedMonth == null
            ? null
            : "${_monthName(selectedMonth!.month)} ${selectedMonth!.year}",

        // dropdown items
        items: months.map((m) => m["label"].toString()).toList(),

        // onChanged
        onChanged: (label) {
          final selected = months.firstWhere((m) => m["label"] == label);
          onChanged(selected["value"]);
        },

        showShadow: true,
      ),
    );
  }
}
