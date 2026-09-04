import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'change_new_screen.dart';

class BulkChangeNewScreen extends StatefulWidget {
  const BulkChangeNewScreen({super.key});

  @override
  State<BulkChangeNewScreen> createState() => _BulkChangeNewScreenState();
}

class _BulkChangeNewScreenState extends State<BulkChangeNewScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isDownloadingExcel = false;
  AdminFilterModel? appliedFilters;

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider provider) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (provider.selectedRegion.isNotEmpty &&
            provider.selectedRegion != 'All');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(AdminProvider provider) async {
    setState(() {
      appliedFilters = null;
    });
    provider.selectRegion('All');
    await provider.fetchBulkChangeReport('All');
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider provider,
  ) async {
    final regions = [
      'All',
      ...provider.allRegionsList
          .map((e) => e.regionName.toString())
          .where((e) => e.isNotEmpty && e != 'All')
          .toSet()
          .toList()
    ];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters ??
              AdminFilterModel(
                region: provider.selectedRegion == 'All' ||
                        provider.selectedRegion.isEmpty
                    ? null
                    : provider.selectedRegion,
              ),
          showDate: false,
          showRegion: true,
          showRoute: false,
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
          showProduct: false,
          showStaffType: false,
          showStaff: false,
          showServiceDay: false,
          showFoc: false,
          showMFoc: false,
          showPetBottle: false,
          showPrice: false,
          showDsrBottles: false,
          regions: regions,
          onRegionChanged: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            provider.selectRegion(sel);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : 'All';
      provider.selectRegion(selectedReg);
      await provider.fetchBulkChangeReport(selectedReg);
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      if (provider.allRegionsList.isEmpty) {
        provider.fetchAllRegions();
      }
      provider.fetchBulkChangeReport(provider.selectedRegion.isNotEmpty
          ? provider.selectedRegion
          : 'All');
    });
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      if (provider.hasMoreBulkChange && !provider.isLoadingMoreBulkChange) {
        provider.fetchMoreBulkChangeReport();
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return Container(
          decoration: BoxDecoration(
            color: clFFFFFF,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                spreadRadius: -4,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                spreadRadius: -8,
                blurRadius: 16,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: cl000000.withOpacity(0.06),
                          spreadRadius: 0,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text_Widget(
                              text: 'Bulk Change',
                              fontSize: 20,
                              fontweight: FontWeight.w600,
                              color: black1111,
                            ),
                            const Spacer(),
                            ReportFilterButton(
                              onTap: () => _openFilterDialog(context, provider),
                              hasActiveFilters: _hasActiveFilters(provider),
                            ),
                            const SizedBox(width: 10),
                            ReportActionButton(
                              icon: Icons.refresh,
                              tooltip: 'Refresh',
                              onTap: () => _onRefresh(provider),
                            ),
                            const SizedBox(width: 10),
                            ExcelDownloadButton(
                              isLoading: _isDownloadingExcel,
                              onTap: () async {
                                if (_isDownloadingExcel) return;
                                setState(() => _isDownloadingExcel = true);
                                try {
                                  await provider.downloadBulkChangeReportAsExcelApi(
                                      region: provider.selectedRegion);
                                } finally {
                                  if (mounted) {
                                    setState(() => _isDownloadingExcel = false);
                                  }
                                }
                              },
                            ),
                            const SizedBox(width: 10),
                            PrimaryButton_Widget(
                              text: 'Change',
                              width: 140,
                              height: 40,
                              fontSize: 14,
                              fontweight: wt500,
                              onPressed: () {
                                provider.clearAllChangeScreenFilters();
                                callNext(const ChangeNewScreen(), context);
                              },
                            ),
                          ],
                        ),
                        AdminAppliedFiltersWidget(
                            appliedFilters: appliedFilters),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Expanded(
                    child: Container(
                      color: clFFFFFF,
                      padding: const EdgeInsets.all(8),
                      child: buildList(provider),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildList(AdminProvider provider) {
    if (provider.isLoadingBulkChangeReport) {
      return const Center(
        child: CircularProgressIndicator(color: blue0DED),
      );
    }

    final list = provider.bulkChangeList;

    if (list.isEmpty) {
      return Center(
        child: Text(
          "No results found!",
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    final int extraCount = provider.isLoadingMoreBulkChange ? 1 : 0;

    return ListView.separated(
      controller: _scrollController,
      itemCount: list.length + extraCount,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index < list.length) {
          final item = list[index];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: clFFFFFF,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyEBEB, width: 1),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: buildColumn(
                    "${index + 1}.  From",
                    item.fromRegion,
                    item.fromRoute,
                    item.fromLocation,
                    item.fromSalesExecutive,
                    item.fromBuilding,
                    item.fromBuildingNumber,
                    item.fromServiceDay.join(', '),
                    item.fromCustomerPrice,
                    item.fromFoc,
                    item.fromMfoc,
                    item.fromCustomerStatus,
                    item.fromCustomerCategory,
                    item.fromCustomerType,
                    item.fromVatCategory,
                    item.fromSection,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: buildColumn(
                    "To",
                    item.toRegion,
                    item.toRoute,
                    item.toLocation,
                    item.toSalesExecutive,
                    item.toBuilding,
                    item.toBuildingNumber,
                    item.toServiceDay.join(', '),
                    item.toCustomerPrice,
                    item.toFoc,
                    item.toMfoc,
                    item.toCustomerStatus,
                    item.toCustomerCategory,
                    item.toCustomerType,
                    item.toVatCategory,
                    item.toSection,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      DateFormat("dd-MM-yyyy").format(item.addedTime),
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: grey5454,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xffEAF7EC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xff4CAF50),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        "${item.changedCustomers} Customers",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff2E7D32),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        } else {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff2C3F9D),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  Widget buildColumn(
    String title,
    String region,
    String route,
    String location,
    String salesExecutive,
    String building,
    String buildingNumber,
    String serviceDay,
    String customerPrice,
    String foc,
    String mFoc,
    String customerStatus,
    String customerCategory,
    String customerType,
    String vatCategory,
    String section,
  ) {
    TextStyle bold = GoogleFonts.poppins(fontWeight: FontWeight.w500);
    TextStyle normal = GoogleFonts.poppins(fontWeight: FontWeight.w400);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: bold.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: black1111,
          ),
        ),
        const SizedBox(height: 12),
        infoRow("Region", region, bold, normal),
        infoRow("Route", route, bold, normal),
        infoRow("Location", location, bold, normal),
        infoRow("Customer Price", customerPrice, bold, normal),
        infoRow("Foc", foc, bold, normal),
        infoRow("Mfoc", mFoc, bold, normal),
        infoRow("Customer Status", customerStatus, bold, normal),
        infoRow("Customer Category", customerCategory, bold, normal),
        infoRow("Customer Type", customerType, bold, normal),
        infoRow("Customer VAT Category", vatCategory, bold, normal),
        infoRow("Section", section, bold, normal),
        infoRow("Added By", salesExecutive, bold, normal),
        infoRow("Building", building, bold, normal),
        infoRow("Building Number", buildingNumber, bold, normal),
        infoRow("Service Day", serviceDay, bold, normal),
      ],
    );
  }

  Widget infoRow(
      String label, String? value, TextStyle bold, TextStyle normal) {
    final displayValue =
        (value == null || value.trim().isEmpty || value.trim() == 'null')
            ? '-'
            : value.trim();

    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: normal.copyWith(color: grey5454, fontSize: 13.5),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              displayValue,
              style: bold.copyWith(color: black1111, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}
