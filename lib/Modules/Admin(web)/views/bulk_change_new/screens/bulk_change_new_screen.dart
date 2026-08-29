import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import 'change_new_screen.dart';

class BulkChangeNewScreen extends StatefulWidget {
  const BulkChangeNewScreen({super.key});

  @override
  State<BulkChangeNewScreen> createState() => _BulkChangeNewScreenState();
}

class _BulkChangeNewScreenState extends State<BulkChangeNewScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isDownloadingExcel = false;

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
        final regions = [
          'All',
          ...provider.allRegionsList.map((e) => e.regionName.toString()).toSet()
        ];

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
                  buildHeader(context, provider),
                  sizedBoxHT10,
                  buildFilterRow(regions, provider),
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

  Widget buildHeader(BuildContext context, AdminProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Bulk Change",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              provider.clearAllChangeScreenFilters();
              callNext(const ChangeNewScreen(), context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              foregroundColor: blue3F9D,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(42),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 29, vertical: 14),
            ),
            child: Text(
              "Change",
              style: GoogleFonts.poppins(
                fontSize: 19,
                fontWeight: FontWeight.w500,
                color: clFFFFFF,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFilterRow(List<String> regions, AdminProvider provider) {
    final count = provider.totalBulkChangeCount > 0
        ? provider.totalBulkChangeCount
        : provider.bulkChangeList.length;

    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: cl000000.withValues(alpha: 0.10),
            spreadRadius: 0,
            blurRadius: 15,
            offset: const Offset(1, 4),
          ),
        ],
      ),
      child: Wrap(
        spacing: 14,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ...regions.map((region) {
            final isSelected = provider.selectedRegion == region;
            return ChoiceChip(
              showCheckmark: false,
              padding: const EdgeInsets.all(10),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    region,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isSelected
                          ? clFFFFFF
                          : (region == "All" ? black1111 : grey5454),
                    ),
                  ),
                  if (isSelected) const SizedBox(width: 5),
                  if (isSelected)
                    Container(
                      decoration: BoxDecoration(
                        color: clFFFFFF.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 1),
                      child: Text(
                        count.toString(),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: clFFFFFF,
                        ),
                      ),
                    ),
                ],
              ),
              selected: isSelected,
              onSelected: (_) async {
                provider.selectRegion(region);
                await provider.fetchBulkChangeReport(region);
              },
              selectedColor: const Color(0xff2C3F9D),
              backgroundColor: clFFFFFF,
              elevation: 4,
              shadowColor: const Color(0xff0C0C0D).withValues(alpha: 0.15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  width: 1,
                  color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                ),
              ),
            );
          }),
          if (provider.isLoadingRegions || provider.allRegionsList.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff2C3F9D),
                ),
              ),
            ),
          SizedBox(
            width: 50,
            height: 50,
            child: ExcelDownloadButton(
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
          ),
        ],
      ),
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
