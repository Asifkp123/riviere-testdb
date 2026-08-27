import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class ReportFileScreen extends StatefulWidget {
  const ReportFileScreen({super.key});

  @override
  State<ReportFileScreen> createState() => _ReportFileScreenState();
}

class _ReportFileScreenState extends State<ReportFileScreen> {
  final TextEditingController searchController = TextEditingController();

  ReportFilterModel? appliedFilters;

  int currentPage = 1;
  int rowsPerPage = 50;

  final List<Map<String, String>> customers = [
    {
      'region': 'Dubai',
      'route': '62',
      'type': 'Residence',
      'name': 'Aminah Zahir',
      'id': 'J48759655',
    },
    {
      'region': 'Abud Abi',
      'route': '40',
      'type': 'Corporate',
      'name': 'Khalid Rahman',
      'id': 'J48759655',
    },
    {
      'region': 'Sharjah',
      'route': '40',
      'type': 'Shop',
      'name': 'Fatima Noor',
      'id': 'J48759655',
    },
    {
      'region': 'Al Ain',
      'route': '40',
      'type': 'Watchman',
      'name': 'Zayd Malik',
      'id': 'J48759655',
    },
    {
      'region': 'Ajman',
      'route': '40',
      'type': 'Residence',
      'name': 'Layla Asim',
      'id': 'J48759655',
    },
    {
      'region': 'Ajman',
      'route': '40',
      'type': 'Residence',
      'name': 'Omar Farooq',
      'id': 'J48759655',
    },
    {
      'region': 'Ajman',
      'route': '40',
      'type': 'Residence',
      'name': 'Samira Jamil',
      'id': 'J48759655',
    },
    {
      'region': 'Ajman',
      'route': '40',
      'type': 'Residence',
      'name': 'Yusuf Tariq',
      'id': 'J48759655',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _openFilterDialog() async {
    final ReportFilterModel? result = await showDialog<ReportFilterModel>(
      context: context,
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          routes: const [
            '40',
            '41',
            '42',
            '43',
          ],
          serviceDays: const [
            'Sunday',
            'Monday',
            'Tuesday',
            'Wednesday',
          ],
          locations: const [
            'Dubai',
            'Abu Dhabi',
            'Sharjah',
            'Ajman',
          ],
          staffs: const [
            'Staff 1',
            'Staff 2',
            'Staff 3',
          ],
          products: const [
            'Product 1',
            'Product 2',
            'Product 3',
          ],
          regions: const [
            'Fujairah - Ras Al Khaimah',
            'Sharjah - Ajman',
            'Dev test region',
            'Al Ain',
            'Al Barsha',
            'Test Qatar',
            'Test region',
            'Abu Dhabi',
            'Dubai',
          ],
          customerTypes: const [
            'Residence Customer',
            'Shop',
            'Corporate Customer',
            'Watchman',
            'Credit Customer',
            'One - time Customer',
          ],
          staffTypes: const [
            'Sales Man',
            'Sales Executive',
            'Driver',
            'Customer Care',
          ],
          buildingNames: const [
            'Building A',
            'Building B',
            'Tower 1',
            'Tower 2',
          ],
          buildingNumbers: const [
            '101',
            '102',
            '201',
            '202',
          ],
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // HEADER
                  ReportHeaderWidget(
                    title: 'Customer Consumption Report',
                    isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                    onToggleSidebar: () {
                      sidebarProvider.toggleReportSidebarVisibility();
                    },
                  ),

                  // MAIN REPORT CONTENT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        12,
                        18,
                        12,
                        16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // SEARCH + FILTER + ACTION BUTTONS
                          Row(
                            children: [
                              CustomSearchFieldForReports(
                                controller: searchController,
                                width: 235,
                                onChanged: (value) {
                                  // Perform search
                                },
                              ),
                              const SizedBox(width: 10),
                              ReportFilterButton(
                                onTap: _openFilterDialog,
                                hasActiveFilters: appliedFilters != null,
                              ),
                              const SizedBox(width: 10),
                              ReportSearchButton(
                                onTap: () {
                                  // Perform search
                                },
                              ),
                              const Spacer(),
                              ReportActionButton(
                                icon: Icons.refresh,
                                onTap: () {
                                  setState(() {
                                    appliedFilters = null;
                                    searchController.clear();
                                  });
                                },
                              ),
                              const SizedBox(width: 10),
                              ReportActionButton(
                                icon: Icons.table_view_outlined,
                                onTap: () {
                                  // Export Excel
                                },
                              ),
                            ],
                          ),

                          // APPLIED FILTER PILLS
                          ReportAppliedFiltersWidget(
                            appliedFilters: appliedFilters,
                          ),

                          const SizedBox(height: 12),

                          // CUSTOMERS TABLE
                          Expanded(
                            child: ReportCustomerTableWidget(
                              customers: customers,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // PAGINATION
                          ReportPaginationWidget(
                            currentPage: currentPage,
                            totalPages: 35,
                            rowsPerPage: rowsPerPage,
                            onPageChanged: (page) {
                              setState(() {
                                currentPage = page;
                              });
                            },
                            onRowsPerPageTap: () {
                              // Show row count options
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
