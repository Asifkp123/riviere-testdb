import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/performance_report_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/performance_report_widgets.dart';

class PerformanceReportScreen extends StatefulWidget {
  const PerformanceReportScreen({super.key});

  @override
  State<PerformanceReportScreen> createState() => _PerformanceReportScreenState();
}

class _PerformanceReportScreenState extends State<PerformanceReportScreen> {
  DateTime? _fromDate;
  DateTime? _toDate;
  String _selectedStaffType = kPerformanceStaffTypes.first;
  String _selectedStaffName = 'All Staff';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      adminProvider.loadPerformanceFilterOptions();
    });
  }

  void _resetFilters() {
    setState(() {
      _fromDate = null;
      _toDate = null;
      _selectedStaffType = kPerformanceStaffTypes.first;
      _selectedStaffName = 'All Staff';
    });
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    adminProvider.resetPerformanceReport();
  }

  void _onSearch() {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    adminProvider.fetchPerformanceReport(
      fromDate: _fromDate,
      toDate: _toDate,
      staffType: _selectedStaffType,
      staffName: _selectedStaffName,
    );
  }

  void _onExportExcel(AdminProvider adminProvider) {
    if (adminProvider.paginatedPerformanceReportList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No data available to export"),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    adminProvider.exportPerformanceReportToExcel(adminProvider.paginatedPerformanceReportList);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Exporting Performance Report to Excel..."),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminProvider = Provider.of<AdminProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Top Header Bar
          PerformanceReportHeader(
            isSidebarVisible: sidebarProvider.isReportSidebarVisible,
            onToggleSidebar: () => sidebarProvider.toggleReportSidebarVisibility(),
          ),

          // 2. Filter Panel
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Filters",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      // 1. Date Range
                      PerformanceDateRangePickerField(
                        fromDate: _fromDate,
                        toDate: _toDate,
                        onTap: () {
                          showPerformanceDateRangeDialog(
                            context: context,
                            initialFromDate: _fromDate,
                            initialToDate: _toDate,
                            onDateRangeSelected: (start, end) {
                              setState(() {
                                _fromDate = start;
                                _toDate = end;
                              });
                            },
                          );
                        },
                      ),

                      // 2. Staff Type (Searchable)
                      PerformanceSearchableDropdown(
                        width: 200,
                        value: _selectedStaffType,
                        options: kPerformanceStaffTypes,
                        hint: "Staff Type",
                        searchHint: "Search staff type...",
                        icon: Icons.badge_outlined,
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedStaffType = val);
                        },
                      ),

                      // 3. Staff Name (Searchable)
                      PerformanceSearchableDropdown(
                        width: 230,
                        value: adminProvider.performanceStaffNamesList.contains(_selectedStaffName)
                            ? _selectedStaffName
                            : 'All Staff',
                        options: adminProvider.performanceStaffNamesList.isNotEmpty
                            ? adminProvider.performanceStaffNamesList
                            : kPerformanceStaffNames,
                        hint: "Staff Name",
                        searchHint: "Search staff name...",
                        icon: Icons.person_outline,
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedStaffName = val);
                        },
                      ),

                      // Search Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                        ),
                        onPressed: _onSearch,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search, color: Colors.white, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              "Search",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Reset Button
                      InkWell(
                        onTap: _resetFilters,
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blue3F9D,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.replay, color: Colors.white, size: 20),
                        ),
                      ),

                      // Excel Export Button
                      InkWell(
                        onTap: () => _onExportExcel(adminProvider),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Image.asset(
                              "assets/web/images/excel icon.png",
                              scale: 4.5,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 3. Data Table View
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: adminProvider.isLoadingPerformanceReport
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: blue3F9D,
                        ),
                      )
                    : Stack(
                        children: [
                          PerformanceReportTable(
                            data: adminProvider.paginatedPerformanceReportList,
                            emptyMessage: !adminProvider.hasSearchedPerformanceReport
                                ? "Please select filters and click Search to view the Performance Report"
                                : "No performance records found for the selected filters",
                          ),
                          if (adminProvider.isLoadingMorePerformanceReport)
                            Positioned.fill(
                              child: Container(
                                color: Colors.white.withValues(alpha: 0.5),
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
              ),
            ),
          ),

          // 4. Pagination Footer
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: PerformancePaginationFooter(
                totalEntries: adminProvider.performanceReportTotalEntries,
                currentPage: adminProvider.performanceReportCurrentPage,
                totalPages: adminProvider.performanceReportTotalPages,
                onPageChanged: (page) => adminProvider.setPerformanceReportPage(page),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
