import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class FOCReportGM extends StatefulWidget {
  const FOCReportGM({super.key});

  @override
  State<FOCReportGM> createState() => _FOCReportGMState();
}

class _FOCReportGMState extends State<FOCReportGM> {
  final ScrollController _scrollController = ScrollController();
  ReportFilterModel? appliedFilters;

  int currentPage = 1;
  int rowsPerPage = 50;

  static ReportFilterModel _getTodayDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      dateRange: DateTimeRange(
        start: DateTime(now.year, now.month, now.day),
        end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    appliedFilters = _getTodayDefaultFilter();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      if (provider.gmRegionList.isEmpty) provider.fetchGMRegions();
      provider.fetchAllRoutesForGM();
      provider.fetchStaffForGM();
      provider.clearGMFocFilters();
      _fetchData(page: 0);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _fetchData({int page = 0}) {
    if (!mounted) return;
    final provider = Provider.of<GeneralProvider>(context, listen: false);

    DateTime? fromDate = appliedFilters?.dateRange?.start;
    DateTime? toDate = appliedFilters?.dateRange?.end;

    provider.fetchGMFOCReport(
      context: context,
      page: page,
      pageSize: rowsPerPage,
      region: appliedFilters?.region,
      route: appliedFilters?.route,
      staffType: appliedFilters?.staffType,
      staffName: appliedFilters?.staff,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  void _openFilterDialog(
    BuildContext context,
    GeneralProvider provider,
  ) async {
    if (provider.gmRegionList.isEmpty) {
      await provider.fetchGMRegions();
    }
    if (provider.isGMRouteCacheEmpty) {
      await provider.fetchAllRoutesForGM();
    }
    await provider.fetchStaffForGM();
    if (!context.mounted) return;

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          // Enabled filters for FOC Request Report
          showDate: true,
          showRegion: true,
          showRoute: true,
          showStaffType: true,
          showStaff: true,
          showCustomerType: false,
          showServiceDay: false,
          showProduct: false,
          showLocation: false,
          showBuildingDetails: false,
          showCreatedDate: false,
          showPurchaseDate: false,
          showFoc: false,
          showMfoc: false,
          showPetBottleCustomer: false,
          showPetBottleFoc: false,
          showConsumptionBottle: false,
          showDsrBottles: false,
          showPrice: false,
          showOthers: false,
          // Dynamic data options
          regions: provider.gmRegionList,
          routes: provider.getRoutesByRegion(appliedFilters?.region),
          onGetRoutesByRegion: (region) {
            return provider.getRoutesByRegion(region);
          },
          staffTypes: const [
            'SALES MAN',
            'SALES EXECUTIVE',
            'DRIVER',
            'CUSTOMER CARE',
          ],
          onGetStaffsByRegionAndType: (region, staffType) {
            return provider.getStaffsByRegionAndType(region, staffType);
          },
          onGetStaffsByRegionRouteAndType: (region, route, staffType) {
            return provider.getStaffsByRegionAndType(region, staffType,
                route: route);
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result;
        currentPage = 1;
      });

      final selectedRegion = result.region ?? 'Region';
      provider.setGMFocReqRegion(selectedRegion);

      if (result.route != null &&
          result.route!.isNotEmpty &&
          result.route != 'All' &&
          result.route != 'Route') {
        provider.setGMFocReqRoute(result.route!);
      } else {
        provider.setGMFocReqRoute('Route');
      }

      if (result.staffType != null &&
          result.staffType!.isNotEmpty &&
          result.staffType != 'All' &&
          result.staffType != 'Staff Type') {
        provider.setGMFocStaffType(result.staffType!);
      } else {
        provider.setGMFocStaffType('Staff Type');
      }

      if (result.staff != null &&
          result.staff!.isNotEmpty &&
          result.staff != 'All' &&
          result.staff != 'Staff') {
        provider.setGMFocStaffName(result.staff!);
      } else {
        provider.setGMFocStaffName('Staff');
      }

      if (result.dateRange != null) {
        provider.setGMFocReqFromDate(result.dateRange!.start);
        provider.setGMFocReqToDate(result.dateRange!.end);
      } else {
        provider.clearGMFocReqDateRange();
      }

      _fetchData(page: 0);
    }
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [20, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        _fetchData(page: 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final provider = Provider.of<GeneralProvider>(context);

    final totalPages =
        provider.gmFocTotalPages > 0 ? provider.gmFocTotalPages : 1;
    final currentPg = (provider.gmFocCurrentPage + 1).clamp(1, totalPages);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // ── Fixed header + filters ──
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<GeneralProvider>(
              builder: (context, provider, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTitleBar(context, sidebarProvider),
                    sizedBoxHT10,
                    _buildFiltersRow(context, provider),
                    sizedBoxHT10,
                    _buildStatusTabs(provider),
                    sizedBoxHT10,
                  ],
                );
              },
            ),
          ),

          // ── Scrollable table body ──
          Expanded(
            child: Consumer<GeneralProvider>(
              builder: (context, provider, _) {
                if (provider.isLoadingGMFOCReport) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                  );
                }

                if (!provider.isGMFocReportFetched) {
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

                final int count = provider.gmFocRequestType == 'FOC'
                    ? provider.gmFocRequestList.length
                    : provider.gmFocRequestType == 'MARKETING_FOC'
                        ? provider.gmMarketingFOCList.length
                        : provider.gmPetBottleFOCList.length;

                if (provider.gmFocErrorMessage != null && count == 0) {
                  return Center(
                    child: Text(
                      provider.gmFocErrorMessage!,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                    ),
                  );
                }

                if (count == 0) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined,
                            size: 48, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No ${_typeLabel(provider.gmFocRequestType)} requests found',
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 14),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: provider.gmFocRequestType == 'FOC'
                              ? _FOCTable(
                                  list: provider.gmFocRequestList,
                                  currentPage: currentPg,
                                  rowsPerPage: rowsPerPage,
                                )
                              : provider.gmFocRequestType == 'MARKETING_FOC'
                                  ? _MarketingFOCTable(
                                      list: provider.gmMarketingFOCList,
                                      currentPage: currentPg,
                                      rowsPerPage: rowsPerPage,
                                    )
                                  : _PetBottleFOCTable(
                                      list: provider.gmPetBottleFOCList,
                                      currentPage: currentPg,
                                      rowsPerPage: rowsPerPage,
                                    ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── PAGINATION FOOTER ──────────────
                    _buildPaginationRow(currentPg, totalPages),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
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

  Widget _buildTitleBar(
      BuildContext context, DashboardScreenProviderForAdmin sidebarProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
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
                  child: Image.asset('assets/web/arrow-right-double.png',
                      scale: 4),
                ),
              ),
            ),
          const SizedBox(width: 16),
          Text_Widget(
            text: 'FOC Request Report',
            fontSize: 22,
            fontweight: wt500,
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersRow(BuildContext context, GeneralProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Type toggle
              _TypeToggle(
                selected: provider.gmFocRequestType,
                onChanged: (val) {
                  provider.setGMFocRequestType(val);
                  if (provider.isGMFocReportFetched) {
                    setState(() {
                      currentPage = 1;
                    });
                    _fetchData(page: 0);
                  }
                },
              ),
              const SizedBox(width: 10),

              // Filter Trigger Button
              ReportFilterButton(
                onTap: () => _openFilterDialog(context, provider),
                hasActiveFilters: appliedFilters != null &&
                    (appliedFilters!.region != null ||
                        appliedFilters!.route != null ||
                        appliedFilters!.staffType != null ||
                        appliedFilters!.staff != null ||
                        appliedFilters!.dateRange != null),
              ),
              const SizedBox(width: 10),

              // Search Button
              ReportSearchButton(
                onTap: () {
                  setState(() {
                    currentPage = 1;
                  });
                  _fetchData(page: 0);
                },
              ),
              const Spacer(),

              // Refresh Button
              RefreshButton(
                onTap: () {
                  setState(() {
                    appliedFilters = _getTodayDefaultFilter();
                    currentPage = 1;
                  });
                  provider.clearGMFocFilters();
                  _fetchData(page: 0);
                },
              ),
              const SizedBox(width: 10),

              // Excel Download Button
              ExcelDownloadButton(
                isLoading: provider.isDownloadingGMFocExcel,
                onTap: () {
                  if (appliedFilters?.dateRange != null) {
                    provider.setGMFocReqFromDate(
                        appliedFilters!.dateRange!.start);
                    provider.setGMFocReqToDate(appliedFilters!.dateRange!.end);
                  }
                  provider.downloadGMFOCReportAsExcel(
                    context,
                    region: appliedFilters?.region,
                    route: appliedFilters?.route,
                    staffType: appliedFilters?.staffType,
                    staffName: appliedFilters?.staff,
                    fromDate: appliedFilters?.dateRange?.start,
                    toDate: appliedFilters?.dateRange?.end,
                  );
                },
              ),
            ],
          ),

          // Applied filter pills
          ReportAppliedFiltersWidget(
            appliedFilters: appliedFilters,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTabs(GeneralProvider provider) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = provider.gmFocRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setGMFocRequestStatus(tab);
                if (provider.isGMFocReportFetched) {
                  setState(() {
                    currentPage = 1;
                  });
                  _fetchData(page: 0);
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 30,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 4,
                      spreadRadius: -0.25,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _tabLabel(tab),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaginationRow(int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        setState(() {
          currentPage = page;
        });
        _fetchData(page: page - 1);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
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
}

// ─────────────────────────────────────────────
// TYPE TOGGLE
// ─────────────────────────────────────────────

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

// ─────────────────────────────────────────────
// STATUS BADGE
// ─────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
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

// ─────────────────────────────────────────────
// FOC TABLE
// ─────────────────────────────────────────────

class _FOCTable extends StatelessWidget {
  final List<dynamic> list;
  final int currentPage;
  final int rowsPerPage;

  const _FOCTable({
    required this.list,
    required this.currentPage,
    required this.rowsPerPage,
  });

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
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
          headingRowColor: WidgetStateProperty.all(blueF3FF),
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
            if (isApproved)
              const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Staff Name'
                      : 'Approved Staff Name')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Date & Time'
                      : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus =
                (item.status ?? 'PENDING').toString().toUpperCase();
            final sl = (currentPage - 1) * rowsPerPage + i + 1;
            return DataRow(
              color: WidgetStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('$sl')),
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
                      ? (item.approvedPrice != null &&
                              item.approvedPrice.toString().isNotEmpty
                          ? item.approvedPrice.toString()
                          : '0.00')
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

// ─────────────────────────────────────────────
// MARKETING FOC TABLE
// ─────────────────────────────────────────────

class _MarketingFOCTable extends StatelessWidget {
  final List<dynamic> list;
  final int currentPage;
  final int rowsPerPage;

  const _MarketingFOCTable({
    required this.list,
    required this.currentPage,
    required this.rowsPerPage,
  });

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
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
          headingRowColor: WidgetStateProperty.all(blueF3FF),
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
            if (isApproved)
              const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Staff Name'
                      : 'Approved Staff Name')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Date & Time'
                      : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus =
                (item.status ?? 'PENDING').toString().toUpperCase();
            final sl = (currentPage - 1) * rowsPerPage + i + 1;
            return DataRow(
              color: WidgetStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('$sl')),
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
                      ? (item.approvedPrice != null &&
                              item.approvedPrice.toString().isNotEmpty
                          ? item.approvedPrice.toString()
                          : '0.00')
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

// ─────────────────────────────────────────────
// PET BOTTLE FOC TABLE
// ─────────────────────────────────────────────

class _PetBottleFOCTable extends StatelessWidget {
  final List<dynamic> list;
  final int currentPage;
  final int rowsPerPage;

  const _PetBottleFOCTable({
    required this.list,
    required this.currentPage,
    required this.rowsPerPage,
  });

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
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
          headingRowColor: WidgetStateProperty.all(blueF3FF),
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
            if (isApproved)
              const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Staff Name'
                      : 'Approved Staff Name')),
            if (!isPending)
              DataColumn(
                  label: _HeaderCell(isRejected
                      ? 'Rejected Date & Time'
                      : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus =
                (item.status ?? 'PENDING').toString().toUpperCase();
            final sl = (currentPage - 1) * rowsPerPage + i + 1;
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
              color: WidgetStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('$sl')),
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
                      ? (item.approvedPrice != null &&
                              item.approvedPrice.toString().isNotEmpty
                          ? item.approvedPrice.toString()
                          : '0.00')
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

// ─────────────────────────────────────────────
// SHARED CELL WIDGETS
// ─────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
  }
}

class _DataText extends StatelessWidget {
  final String text;
  const _DataText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600));
  }
}
