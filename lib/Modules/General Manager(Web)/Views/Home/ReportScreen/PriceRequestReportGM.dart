
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PriceRequestReportGM extends StatefulWidget {
  const PriceRequestReportGM({super.key});

  @override
  State<PriceRequestReportGM> createState() => _PriceRequestReportGMState();
}

class _PriceRequestReportGMState extends State<PriceRequestReportGM> {
  final ScrollController _scrollController = ScrollController();
  ReportFilterModel? appliedFilters;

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
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      if (provider.gmRegionList.isEmpty) provider.fetchGMRegions();
      provider.fetchAllRoutesForGM();
      provider.fetchStaffForGM();
      provider.clearGMPriceRequestFilters();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      provider.fetchMoreGMPriceRequestReport();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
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
          // Enabled filters for Price Request Report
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
      });

      final selectedRegion = result.region ?? 'Region';
      provider.setGMPriceReqRegion(selectedRegion);

      if (result.route != null &&
          result.route!.isNotEmpty &&
          result.route != 'All' &&
          result.route != 'Route') {
        provider.setGMPriceReqRoute(result.route!);
      } else {
        provider.setGMPriceReqRoute('Route');
      }

      if (result.staffType != null &&
          result.staffType!.isNotEmpty &&
          result.staffType != 'All' &&
          result.staffType != 'Staff Type') {
        provider.setGMPriceReqStaffType(result.staffType!);
      } else {
        provider.setGMPriceReqStaffType('Staff Type');
      }

      if (result.staff != null &&
          result.staff!.isNotEmpty &&
          result.staff != 'All' &&
          result.staff != 'Staff') {
        provider.setGMPriceReqStaffName(result.staff!);
      } else {
        provider.setGMPriceReqStaffName('Staff');
      }

      if (result.dateRange != null) {
        provider.setGMPriceReqFromDate(result.dateRange!.start);
        provider.setGMPriceReqToDate(result.dateRange!.end);
      } else {
        provider.clearGMPriceReqDateRange();
      }

      if (provider.isGMPriceRequestFetched) {
        provider.fetchGMPriceRequestReport();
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
                if (provider.isLoadingGMPriceRequests) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                  );
                }

                if (!provider.isGMPriceRequestFetched) {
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

                final isEmpty = provider.gmPriceRequestType == 'WATER_PRICE'
                    ? provider.gmWaterPriceRequestList.isEmpty
                    : provider.gmPetBottleRequestList.isEmpty;

                if (isEmpty) {
                  return const Center(
                    child: Text('No data available',
                        style: TextStyle(fontSize: 16, color: Colors.grey)),
                  );
                }

                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        provider.gmPriceRequestType == 'WATER_PRICE'
                            ? _WaterPriceTable(
                                list: provider.gmWaterPriceRequestList)
                            : _PetBottleTable(
                                list: provider.gmPetBottleRequestList),

                        // ── Load more indicator ──
                        if (provider.isLoadingMoreGMPriceRequests)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: Color(0xFF3F9DFF)),
                            ),
                          ),

                        if (!provider.hasMoreGMPriceRequests && !isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: Text('All records loaded',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 13)),
                            ),
                          ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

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
                  child: Image.asset('assets/web/arrow-right-double.png',
                      scale: 4),
                ),
              ),
            ),
          const SizedBox(width: 16),
          Text_Widget(
            text: 'Price Request Report',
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
                selected: provider.gmPriceRequestType,
                onChanged: (val) {
                  provider.setGMPriceRequestType(val);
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
                  if (appliedFilters?.dateRange != null &&
                      provider.gmPriceReqFromDate == null) {
                    provider.setGMPriceReqFromDate(
                        appliedFilters!.dateRange!.start);
                    provider.setGMPriceReqToDate(
                        appliedFilters!.dateRange!.end);
                  }
                  if (!provider.hasGMPriceRequestFilterSelected) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Please select at least one filter before searching.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }
                  provider.fetchGMPriceRequestReport();
                },
              ),
              const Spacer(),

              // Refresh Button
              RefreshButton(
                onTap: () {
                  setState(() {
                    appliedFilters = _getTodayDefaultFilter();
                  });
                  provider.clearGMPriceRequestFilters();
                  provider.fetchSharedGMRoutes();
                },
              ),
              const SizedBox(width: 10),

              // Excel Download Button
              ExcelDownloadButton(
                isLoading: provider.isDownloadingGMPriceExcel,
                onTap: () {
                  if (appliedFilters?.dateRange != null) {
                    provider.setGMPriceReqFromDate(
                        appliedFilters!.dateRange!.start);
                    provider.setGMPriceReqToDate(
                        appliedFilters!.dateRange!.end);
                  }
                  provider.downloadGMPriceRequestReportAsExcel(context);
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
          final isSelected = provider.gmPriceRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setGMPriceRequestStatus(tab);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 30,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _tabLabel(tab),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.black87,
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
          _tab('WATER_PRICE', 'Water Price'),
          _tab('PET_BOTTLE', 'Pet Bottle'),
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
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(
        status[0].toUpperCase() + status.substring(1).toLowerCase(),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// WATER PRICE TABLE
// ─────────────────────────────────────────────

class _WaterPriceTable extends StatelessWidget {
  final List<WaterPriceRequestModel> list;
  const _WaterPriceTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmPriceRequestStatus;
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Staff Name')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer Name')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Requested Price')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final m = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(m.addedByDate != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
                    : '—')),
                DataCell(_DataText(m.region)),
                DataCell(_DataText(m.route)),
                DataCell(_DataText(m.addedByName)),
                DataCell(_DataText(m.displayCustomerId)),
                DataCell(_DataText(m.customerName)),
                DataCell(_DataText(m.customerPhone)),
                DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
                if (isApproved)
                  DataCell(_DataText(m.approvedPrice.toStringAsFixed(2))),
                if (!isPending)
                  DataCell(_DataText(m.approvedByName.isEmpty ? '—' : m.approvedByName)),
                if (!isPending)
                  DataCell(_DataText(m.approvedDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a').format(m.approvedDate!)
                      : '—')),
                DataCell(_StatusBadge(status: m.approvalStatus)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PET BOTTLE TABLE
// ─────────────────────────────────────────────

class _PetBottleTable extends StatelessWidget {
  final List<PetBottlePriceRequestModel> list;
  const _PetBottleTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmPriceRequestStatus;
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Staff Name')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer Name')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Product')),
            const DataColumn(label: _HeaderCell('Requested Price')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final m = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(m.addedByDate != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
                    : '—')),
                DataCell(_DataText(m.region)),
                DataCell(_DataText(m.route)),
                DataCell(_DataText(m.addedByName)),
                DataCell(_DataText(m.displayCustomerId)),
                DataCell(_DataText(m.customerName)),
                DataCell(_DataText(m.customerPhone)),
                DataCell(_DataText(m.productName)),
                DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
                if (isApproved)
                  DataCell(_DataText(m.approvedPrice.toStringAsFixed(2))),
                if (!isPending)
                  DataCell(_DataText(m.approvedByName.isEmpty ? '—' : m.approvedByName)),
                if (!isPending)
                  DataCell(_DataText(m.approvedDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a').format(m.approvedDate!)
                      : '—')),
                DataCell(_StatusBadge(status: m.approvalStatus)),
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
        style: const TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
  }
}

class _DataText extends StatelessWidget {
  final String text;
  const _DataText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(color: Color(0xFF545454), fontSize: 14, fontWeight: FontWeight.w600));
  }
}