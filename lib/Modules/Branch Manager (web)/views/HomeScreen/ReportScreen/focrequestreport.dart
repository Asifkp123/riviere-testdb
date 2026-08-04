import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class FOCReportBM extends StatefulWidget {
  const FOCReportBM({super.key});

  @override
  State<FOCReportBM> createState() => _FOCReportBMState();
}

class _FOCReportBMState extends State<FOCReportBM> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<BranchManagerProvider>(context, listen: false);
      if (provider.focReqRouteList.isEmpty) provider.fetchBMRoutes();
      provider.clearFOCRFilters();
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
      final provider =
          Provider.of<BranchManagerProvider>(context, listen: false);
      if (provider.hasMoreFOC && !provider.isFetchingMoreFOC) {
        provider.fetchMoreFOC();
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
            child: Consumer<BranchManagerProvider>(
              builder: (context, provider, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTitleBar(context, sidebarProvider, provider),
                    sizedBoxHT10,
                    _buildFiltersRow(context, provider),
                    sizedBoxHT10,
                    _buildStatusTabs(context, provider),
                    sizedBoxHT10,
                  ],
                );
              },
            ),
          ),

          // ── Scrollable table area ─────────────────────────
          Expanded(
            child: Consumer<BranchManagerProvider>(
              builder: (context, provider, _) {
                if (provider.isLoadingFOCReport) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(48),
                      child:
                          CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                    ),
                  );
                }

                if (!provider.isFocReportFetched) {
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
                final int count = provider.focRequestType == 'FOC'
                    ? provider.focRequestList.length
                    : provider.focRequestType == 'MARKETING_FOC'
                        ? provider.marketingFOCList.length
                        : provider.petBottleFOCList.length;

                if (count == 0) {
                  return Center(
                    child: Text(
                      'No ${_typeLabel(provider.focRequestType)} requests found',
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
                        child: provider.focRequestType == 'FOC'
                            ? _FOCTable(list: provider.focRequestList)
                            : provider.focRequestType == 'MARKETING_FOC'
                                ? _MarketingFOCTable(
                                    list: provider.marketingFOCList)
                                : _PetBottleFOCTable(
                                    list: provider.petBottleFOCList),
                      ),

                      // ── Load-more indicator ──────────────
                      if (provider.isFetchingMoreFOC)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: CircularProgressIndicator(
                              color: Color(0xFF3F9DFF)),
                        ),

                      // ── End of list message ──────────────
                      if (!provider.hasMoreFOC && count > 0)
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
      BuildContext context, DashboardScreenProviderForAdmin sidebarProvider, BranchManagerProvider provider) {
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
          InkWell(
            onTap: provider.isDownloadingFOCExcel
                ? null
                : () {
                    provider.downloadExcelFOCReport(context);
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
                  if (provider.isDownloadingFOCExcel) ...[
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xff238D3E),
                      ),
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: provider.focExcelProgress > 0
                          ? "Downloading ${provider.focExcelProgress.toStringAsFixed(0)}%"
                          : "Downloading...",
                      fontSize: 14,
                      fontweight: wt600,
                      color: const Color(0xff238D3E),
                    ),
                  ] else ...[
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
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  // ─── FILTERS ROW ─────────────────────────────────────────

  Widget _buildFiltersRow(
      BuildContext context, BranchManagerProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Type toggle
          _TypeToggle(
            selected: provider.focRequestType,
            onChanged: (val) {
              provider.setFOCRRequestType(val);
            },
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            flex: 1,
            child: AppDateButton(
              fromDate: provider.focReqFromDate,
              toDate: provider.focReqToDate,
              onDateRangeSelected: (start, end) {
                if (start == null && end == null) {
                  provider.setFOCRRequestFromDate(null);
                  provider.setFOCRRequestToDate(null);
                } else {
                  provider.setFOCRRequestFromDate(start);
                  provider.setFOCRRequestToDate(end ?? start);
                }
              },
              onClear: () {
                provider.setFOCRRequestFromDate(null);
                provider.setFOCRRequestToDate(null);
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route dropdown
          Expanded(
            flex: 1,
            child: Consumer<BranchManagerProvider>(
              builder: (context, p, _) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.4),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 1)),
                  ],
                ),
                child: CustomAutocomplete(
                  showTitle: false,
                  onChanged: (v) {
                    if (v.isNotEmpty) {
                      p.setFOCRRequestRoute(v);
                    } else {
                      p.setFOCRRequestRoute('All');
                    }
                  },
                  title: "",
                  hintText: "Routes",
                  hintTextSize: 14,
                  hintTextColor: black1111,
                  options: ['All', ...p.focReqRouteList],
                  onSelected: (String? selection) {
                    if (selection != null) {
                      p.setFOCRRequestRoute(selection);
                    }
                  },
                  borderRadius: 30,
                  borderColor: grey9B9B,
                  showShadow: false,
                  titleStyle: const TextStyle(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Search button
          InkWell(
            onTap: provider.fetchFOCReport,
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
              provider.clearFOCRFilters();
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

  Widget _buildDateButton({
    required BuildContext context,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                spreadRadius: 1,
                blurRadius: 2),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_month, color: grey5454, size: 20),
            const SizedBox(width: 5),
            Flexible(
              child: Text(label,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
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
      BuildContext context, BranchManagerProvider provider) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = provider.focRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setFOCRRequestStatus(tab);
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
    final status = context.watch<BranchManagerProvider>().focRequestStatus;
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
    final status = context.watch<BranchManagerProvider>().focRequestStatus;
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
    final status = context.watch<BranchManagerProvider>().focRequestStatus;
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

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class FOCReportBM extends StatelessWidget {
//   const FOCReportBM({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);

//     // ✅ Auto-fetch once on open
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final provider =
//           Provider.of<BranchManagerProvider>(context, listen: false);

//       if (provider.focReqRouteList.isEmpty) {
//         provider.fetchBMRoutes();
//       }

//       if (!provider.isLoadingFOCReport) {
//         provider.fetchFOCReport();
//       }
//     });

//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F4F4),
//       body: Column(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//             ),
//             child: Consumer<BranchManagerProvider>(
//               builder: (context, provider, _) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     _buildTitleBar(context, sidebarProvider),
//                     sizedBoxHT10,
//                     _buildFiltersRow(context, provider),
//                     sizedBoxHT10,
//                     _buildStatusTabs(context, provider),
//                     sizedBoxHT10,
//                   ],
//                 );
//               },
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Consumer<BranchManagerProvider>(
//                 builder: (context, provider, _) {
//                   if (provider.isLoadingFOCReport) {
//                     return const Padding(
//                       padding: EdgeInsets.all(48),
//                       child: Center(
//                         child:
//                             CircularProgressIndicator(color: Color(0xFF3F9DFF)),
//                       ),
//                     );
//                   }
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: provider.focRequestType == 'FOC'
//                         ? _FOCTable(list: provider.focRequestList)
//                         : provider.focRequestType == 'MARKETING_FOC'
//                             ? _MarketingFOCTable(
//                                 list: provider.marketingFOCList)
//                             : _PetBottleFOCTable(
//                                 list: provider.petBottleFOCList),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─────────────────────────────────────────────
//   // TITLE BAR
//   // ─────────────────────────────────────────────

//   Widget _buildTitleBar(
//       BuildContext context, DashboardScreenProviderForAdmin sidebarProvider) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           if (!sidebarProvider.isReportSidebarVisible)
//             Container(
//               height: 40,
//               width: 40,
//               decoration: BoxDecoration(
//                 color: whiteF4F5,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Center(
//                 child: InkWell(
//                   onTap: sidebarProvider.toggleReportSidebarVisibility,
//                   child: Image.asset(
//                     'assets/web/arrow-right-double.png',
//                     scale: 4,
//                   ),
//                 ),
//               ),
//             ),
//           const SizedBox(width: 16),
//           Text_Widget(
//             text: 'FOC Request Report',
//             fontSize: 22,
//             fontweight: wt500,
//           ),
//         ],
//       ),
//     );
//   }

//   // ─────────────────────────────────────────────
//   // FILTERS ROW
//   // ─────────────────────────────────────────────

//   Widget _buildFiltersRow(
//       BuildContext context, BranchManagerProvider provider) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           // ✅ Type toggle (FOC / Marketing FOC)
//           _TypeToggle(
//             selected: provider.focRequestType,
//             onChanged: (val) {
//               provider.setFOCRRequestType(val);
//               provider.fetchFOCReport();
//             },
//           ),
//           const SizedBox(width: 12),

//           // From date
//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.focReqFromDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.focReqFromDate!)
//                   : 'From Date',
//               onTap: () async {
//                 final picked = await showDatePicker(
//                   context: context,
//                   initialDate: provider.focReqFromDate ?? DateTime.now(),
//                   firstDate: DateTime(2020),
//                   lastDate: DateTime(2030),
//                 );
//                 if (picked != null) {
//                   provider.setFOCRRequestFromDate(picked);
//                 }
//               },
//             ),
//           ),
//           const SizedBox(width: 10),

//           // To date
//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.focReqToDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.focReqToDate!)
//                   : 'To Date',
//               onTap: () async {
//                 final picked = await showDatePicker(
//                   context: context,
//                   initialDate: provider.focReqToDate ?? DateTime.now(),
//                   firstDate: DateTime(2020),
//                   lastDate: DateTime(2030),
//                 );
//                 if (picked != null) {
//                   provider.setFOCRRequestToDate(picked);
//                 }
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Route dropdown
//           Expanded(
//             child: Consumer<BranchManagerProvider>(
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Route',
//                   value: provider.focReqRoute ?? 'All',
//                   options: ['All', ...provider.focReqRouteList],
//                   onChanged: (val) {
//                     provider.setFOCRRequestRoute(val);
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Search button
//           InkWell(
//             onTap: provider.fetchFOCReport,
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: blue3F9D,
//                 borderRadius: BorderRadius.circular(27),
//               ),
//               child: const Row(
//                 children: [
//                   Icon(Icons.search, color: Colors.white),
//                   SizedBox(width: 4),
//                   Text('Search',
//                       style: TextStyle(
//                           color: Colors.white, fontWeight: FontWeight.w500)),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),

//           // Reset button
//           InkWell(
//             onTap: () {
//               provider.clearFOCRFilters();
//               provider.fetchFOCReport();
//             },
//             child: Container(
//               height: 46,
//               width: 46,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(color: grey),
//               ),
//               child: const Center(
//                 child: Icon(Icons.replay, size: 26, color: black0000),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDateButton({
//     required BuildContext context,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(30),
//           border: Border.all(color: Colors.grey),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.4),
//               spreadRadius: 1,
//               blurRadius: 2,
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.calendar_month, color: grey5454, size: 20),
//             const SizedBox(width: 5),
//             Flexible(
//               child: Text(
//                 label,
//                 style: const TextStyle(fontSize: 13),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSimpleDropdown({
//     required String value,
//     required List<String> options,
//     required ValueChanged<String> onChanged,
//     String hint = '',
//   }) {
//     final safeValue = options.contains(value) ? value : options.first;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(26),
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.4),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: DropdownButton<String>(
//         value: safeValue,
//         isExpanded: true,
//         underline: const SizedBox(),
//         style: const TextStyle(color: Colors.black, fontSize: 13),
//         icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
//         items: options
//             .map((o) => DropdownMenuItem(value: o, child: Text(o)))
//             .toList(),
//         onChanged: (v) {
//           if (v != null) onChanged(v);
//         },
//       ),
//     );
//   }

//   // ─────────────────────────────────────────────
//   // STATUS TABS
//   // ─────────────────────────────────────────────
//   Widget _buildStatusTabs(
//       BuildContext context, BranchManagerProvider provider) {
//     const tabs = ['PENDING', 'APPROVED', 'REJECTED'];

//     return Padding(
//       padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
//       child: Row(
//         children: tabs.map((tab) {
//           final isSelected = provider.focRequestStatus == tab;
//           return Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: InkWell(
//               onTap: () {
//                 provider.setFOCRRequestStatus(tab);
//                 provider.fetchFOCReport();
//               },
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 height: 40,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       blurRadius: 5,
//                       spreadRadius: -0.25,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   _tabLabel(tab),
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: isSelected ? Colors.white : Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   String _tabLabel(String tab) {
//     switch (tab) {
//       case 'PENDING':
//         return 'Pending';
//       case 'APPROVED':
//         return 'Approved';
//       case 'REJECTED':
//         return 'Rejected';
//       default:
//         return tab;
//     }
//   }
// }

// // ─────────────────────────────────────────────
// // TYPE TOGGLE
// // ─────────────────────────────────────────────

// class _TypeToggle extends StatelessWidget {
//   final String selected;
//   final ValueChanged<String> onChanged;
//   const _TypeToggle({required this.selected, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0F0F0),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _tab('FOC', 'FOC'),
//           _tab('MARKETING_FOC', 'Marketing FOC'),
//           _tab('PET_BOTTLE_FOC', 'Pet Bottle FOC'), // ✅ add this
//         ],
//       ),
//     );
//   }

//   Widget _tab(String value, String label) {
//     final isSelected = selected == value;
//     return InkWell(
//       onTap: () => onChanged(value),
//       borderRadius: BorderRadius.circular(20),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFF3F9DE0) : Colors.transparent,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black54,
//             fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
//             fontSize: 13,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // STATUS BADGE
// // ─────────────────────────────────────────────

// class _StatusBadge extends StatelessWidget {
//   final String status;
//   const _StatusBadge({required this.status});

//   @override
//   Widget build(BuildContext context) {
//     Color bg;
//     Color fg;
//     switch (status.toUpperCase()) {
//       case 'APPROVED':
//         bg = const Color(0xFFE6F4EA);
//         fg = const Color(0xFF2E7D32);
//         break;
//       case 'REJECTED':
//         bg = const Color(0xFFFDECEC);
//         fg = const Color(0xFFC62828);
//         break;
//       default:
//         bg = const Color(0xFFFFF8E1);
//         fg = const Color(0xFFF57F17);
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Text(
//         status[0].toUpperCase() + status.substring(1).toLowerCase(),
//         style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // FOC TABLE
// // ─────────────────────────────────────────────

// class _FOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _FOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Bottles')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // MARKETING FOC TABLE
// // ─────────────────────────────────────────────

// class _MarketingFOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _MarketingFOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No Marketing FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Bottles')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // PET BOTTLE FOC TABLE
// // ─────────────────────────────────────────────

// class _PetBottleFOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _PetBottleFOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No Pet Bottle FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Product')),
//             DataColumn(label: _HeaderCell('FOC Qty')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];

//             // ✅ Extract product names and quantities from petBottleProducts map
//             final products = item.petBottleProducts as Map<String, dynamic>?;
//             final productNames = products?.values
//                     .map((p) => (p as Map<String, dynamic>?)?['NAME'] ?? '')
//                     .where((n) => n.toString().isNotEmpty)
//                     .join(', ') ??
//                 '';
//             final totalFocQty = products?.values.fold<int>(
//                   0,
//                   (sum, p) =>
//                       sum +
//                       ((p as Map<String, dynamic>?)?['FOC_QUANTITY'] as int? ??
//                           0),
//                 ) ??
//                 0;

//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(productNames)),
//                 DataCell(_DataText('$totalFocQty')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // SHARED CELL WIDGETS
// // ─────────────────────────────────────────────

// class _HeaderCell extends StatelessWidget {
//   final String text;
//   const _HeaderCell(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(text,
//         style: const TextStyle(
//             color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
//   }
// }

// class _DataText extends StatelessWidget {
//   final String text;
//   const _DataText(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(text,
//         style: const TextStyle(
//             color: Color(0xFF545454),
//             fontSize: 14,
//             fontWeight: FontWeight.w600));
//   }
// }
