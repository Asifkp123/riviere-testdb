import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';
import 'package:riviere/Constants/report_section_widgets.dart';

class FocRequestReportScreen extends StatefulWidget {
  const FocRequestReportScreen({super.key});

  @override
  State<FocRequestReportScreen> createState() => _FocRequestReportScreenState();
}

class _FocRequestReportScreenState extends State<FocRequestReportScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adPro = Provider.of<AdminProvider>(context, listen: false);
      final reportsPro = Provider.of<ReportsProvider>(context, listen: false);
      if (adPro.regionListForRepost.length <= 1) {
        adPro.fetchRegionsFromFirestore();
      }
      if (reportsPro.adminPriceReqRegionList.isEmpty) {
        reportsPro.fetchAdminRegions();
      }
      reportsPro.clearAdminFOCRFilters();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final reportsPro =
          Provider.of<ReportsProvider>(context, listen: false);
      if (reportsPro.hasMoreAdminFOC && !reportsPro.isFetchingMoreAdminFOC) {
        final adPro = Provider.of<AdminProvider>(context, listen: false);
        reportsPro.fetchMoreAdminFOCReport(
          region: adPro.selectedRegionForCustomerReport,
          route: adPro.selectedRouteNoForReport,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // ── Header + Filters (fixed top) ──────────────────
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer2<ReportsProvider, AdminProvider>(
              builder: (context, reportsPro, adPro, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTitleBar(context, sidebarProvider),
                    sizedBoxHT10,
                    _buildFiltersRow(context, reportsPro, adPro),
                    sizedBoxHT10,
                    _buildStatusTabs(context, reportsPro, adPro),
                    sizedBoxHT10,
                  ],
                );
              },
            ),
          ),

          // ── Scrollable table area ─────────────────────────
          Expanded(
            child: Consumer2<ReportsProvider, AdminProvider>(
              builder: (context, reportsPro, adPro, _) {
                if (reportsPro.isLoadingAdminFOCReport) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(48),
                      child:
                          CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                    ),
                  );
                }

                if (!reportsPro.isAdminFocReportFetched) {
                  return const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text(
                        'Apply filters and click Search to load report data.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: grey5454,
                        ),
                      ),
                    ),
                  );
                }

                // Current active list length
                final int count = reportsPro.adminFocRequestType == 'FOC'
                    ? reportsPro.adminFocRequestList.length
                    : reportsPro.adminFocRequestType == 'MARKETING_FOC'
                        ? reportsPro.adminMarketingFOCList.length
                        : reportsPro.adminPetBottleFOCList.length;

                if (count == 0) {
                  return Center(
                    child: Text(
                      'No ${_typeLabel(reportsPro.adminFocRequestType)} requests found',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: reportsPro.adminFocRequestType == 'FOC'
                            ? _FOCTable(list: reportsPro.adminFocRequestList)
                            : reportsPro.adminFocRequestType == 'MARKETING_FOC'
                                ? _MarketingFOCTable(
                                    list: reportsPro.adminMarketingFOCList)
                                : _PetBottleFOCTable(
                                    list: reportsPro.adminPetBottleFOCList),
                      ),

                      // ── Load-more indicator ──────────────
                      if (reportsPro.isFetchingMoreAdminFOC)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: CircularProgressIndicator(
                              color: Color(0xFF3F9DFF)),
                        ),

                      // ── End of list message ──────────────
                      if (!reportsPro.hasMoreAdminFOC && count > 0)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'All records loaded',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ),

                      const SizedBox(height: 16),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ─── TITLE BAR ───────────────────────────────────────────

  Widget _buildTitleBar(
      BuildContext context, DashboardScreenProviderForAdmin sidebarProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!sidebarProvider.isReportSidebarVisible)
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: whiteF4F5,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: InkWell(
                  onTap: sidebarProvider.toggleReportSidebarVisibility,
                  child: Image.asset('assets/web/arrow-right-double.png', scale: 4),
                ),
              ),
            ),
          const SizedBox(width: 16),
          Text_Widget(
            text: 'FOC Request Report',
            fontSize: 22,
            fontweight: wt500,
          ),
          const Spacer(),
          Consumer<ReportsProvider>(
            builder: (context, reportsPro, _) {
              if (reportsPro.isDownloadingAdminFocExcel) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xff238D3E),
                    ),
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  reportsPro.downloadAdminFOCReportAsExcel(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xff238D3E)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/web/images/excel icon.png",
                        height: 20,
                        width: 20,
                        color: const Color(0xff238D3E),
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.download,
                            color: Color(0xff238D3E),
                            size: 20,
                          );
                        },
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Download Excel",
                        fontSize: 14,
                        fontweight: wt600,
                        color: const Color(0xff238D3E),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  // ─── FILTERS ROW ─────────────────────────────────────────

  Widget _buildFiltersRow(
      BuildContext context, ReportsProvider reportsPro, AdminProvider adPro) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Type toggle
          _TypeToggle(
            selected: reportsPro.adminFocRequestType,
            onChanged: (val) {
              reportsPro.setAdminFocRequestType(val);
              if (reportsPro.isAdminFocReportFetched) {
                reportsPro.fetchAdminFOCReport(
                  region: adPro.selectedRegionForCustomerReport,
                  route: adPro.selectedRouteNoForReport,
                );
              }
            },
          ),
          const SizedBox(width: 12),

          // Region dropdown
          Expanded(
            flex: 1,
            child: Consumer<ReportsProvider>(
              builder: (context, p, _) => _buildSimpleDropdown(
                value: p.adminPriceReqRegion,
                options: ['Region', ...p.adminPriceReqRegionList],
                hint: 'Select Region',
                onChanged: (val) {
                  p.setAdminPriceReqRegion(val);
                  adPro.selectedRegionForCustomerReport = val;
                },
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            flex: 1,
            child: AppDateButton(
              fromDate: reportsPro.adminFocReqFromDate,
              toDate: reportsPro.adminFocReqToDate,
              onDateRangeSelected: (start, end) {
                if (start == null && end == null) {
                  reportsPro.setAdminFocReqFromDate(null);
                  reportsPro.setAdminFocReqToDate(null);
                } else {
                  reportsPro.setAdminFocReqFromDate(start);
                  reportsPro.setAdminFocReqToDate(end ?? start);
                }
              },
              onClear: () {
                reportsPro.setAdminFocReqFromDate(null);
                reportsPro.setAdminFocReqToDate(null);
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route Dropdown
          Expanded(
            flex: 1,
            child: CustomDropdownButton(
              width: double.infinity,
              key: ValueKey(adPro.selectedRegionForCustomerReport),
              onChanged: (v) =>
                  adPro.setSelectedRouteForCustomerReport(v),
              hintText: "Route",
              options: adPro.getRoutesByRegion(
                  context, adPro.selectedRegionForCustomerReport),
              onSelected: (String? selection) {
                if (selection != null) {
                  adPro.setSelectedRouteForCustomerReport(selection);
                }
              },
            ),
          ),
          const SizedBox(width: 12),

          // Search button
          InkWell(
            onTap: () {
              reportsPro.fetchAdminFOCReport(
                region: adPro.selectedRegionForCustomerReport,
                route: adPro.selectedRouteNoForReport,
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(27),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.white),
                  SizedBox(width: 4),
                  Text('Search',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Reset button
          InkWell(
            onTap: () {
              adPro.selectedRegionForCustomerReport = 'Region';
              adPro.setSelectedRouteForCustomerReport('Route');
              reportsPro.clearAdminFOCRFilters();
            },
            child: Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: grey),
              ),
              child: const Center(
                  child: Icon(Icons.replay, size: 26, color: black0000)),
            ),
          ),
        ],
      ),
    );
  }
 Widget _buildSimpleDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String> onChanged,
    String hint = '',
  }) {
    final safeValue = options.contains(value) ? value : options.first;
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            spreadRadius: 1,
            blurRadius: 2,
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safeValue,
          isExpanded: true,
          isDense: true,
          style: const TextStyle(color: Colors.black, fontSize: 13),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
  // ─── STATUS TABS ─────────────────────────────────────────

  Widget _buildStatusTabs(
      BuildContext context, ReportsProvider reportsPro, AdminProvider adPro) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = reportsPro.adminFocRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                reportsPro.setAdminFocRequestStatus(tab);
                if (reportsPro.isAdminFocReportFetched) {
                  reportsPro.fetchAdminFOCReport(
                    region: adPro.selectedRegionForCustomerReport,
                    route: adPro.selectedRouteNoForReport,
                  );
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 40,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 5,
                      spreadRadius: -0.25,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  _tabLabel(tab),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _tabLabel(String tab) {
    switch (tab) {
      case 'PENDING':
        return 'Pending';
      case 'APPROVED':
        return 'Approved';
      case 'REJECTED':
        return 'Rejected';
      default:
        return tab;
    }
  }

  String _typeLabel(String type) {
    switch (type) {
      case 'FOC':
        return 'FOC';
      case 'MARKETING_FOC':
        return 'Marketing FOC';
      case 'PET_BOTTLE_FOC':
        return 'Pet Bottle FOC';
      default:
        return type;
    }
  }
}

// ─── TYPE TOGGLE ─────────────────────────────────────────────

class _TypeToggle extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _TypeToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _tab('FOC', 'FOC'),
          _tab('MARKETING_FOC', 'Marketing FOC'),
          _tab('PET_BOTTLE_FOC', 'Pet Bottle FOC'),
        ],
      ),
    );
  }

  Widget _tab(String value, String label) {
    final isSelected = selected == value;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F9DE0) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black54,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ─── STATUS BADGE ────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        bg = const Color(0xFFE6F4EA);
        fg = const Color(0xFF2E7D32);
        break;
      case 'REJECTED':
        bg = const Color(0xFFFDECEC);
        fg = const Color(0xFFC62828);
        break;
      default:
        bg = const Color(0xFFFFF8E1);
        fg = const Color(0xFFF57F17);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(
        status[0].toUpperCase() + status.substring(1).toLowerCase(),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

// ─── FOC TABLE ───────────────────────────────────────────────

class _FOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _FOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<ReportsProvider>().adminFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Bottles')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── MARKETING FOC TABLE ─────────────────────────────────────

class _MarketingFOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _MarketingFOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<ReportsProvider>().adminFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Bottles')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── PET BOTTLE FOC TABLE ────────────────────────────────────

class _PetBottleFOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _PetBottleFOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<ReportsProvider>().adminFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Product')),
            const DataColumn(label: _HeaderCell('FOC Qty')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            final products = item.petBottleProducts as Map<String, dynamic>?;
            final productNames = products?.values
                    .map((p) => (p as Map<String, dynamic>?)?['NAME'] ?? '')
                    .where((n) => n.toString().isNotEmpty)
                    .join(', ') ??
                '';
            final totalFocQty = products?.values.fold<int>(
                  0,
                  (sum, p) =>
                      sum +
                      ((p as Map<String, dynamic>?)?['FOC_QUANTITY'] as int? ??
                          0),
                ) ??
                0;
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(productNames)),
                DataCell(_DataText('$totalFocQty')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── SHARED CELL WIDGETS ─────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
}

class _DataText extends StatelessWidget {
  final String text;
  const _DataText(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: Color(0xFF545454), fontSize: 14, fontWeight: FontWeight.w600));
}
