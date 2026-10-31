import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/calendarWidgets/app_date_button.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Branch Controller/settlementReportProviderBM.dart';
import 'dart:math' as math;

class SettlementreportBranch extends StatefulWidget {
  final String regionId;
  final String? regionName;
  const SettlementreportBranch({super.key, required this.regionId, this.regionName});

  @override
  State<SettlementreportBranch> createState() => _SettlementreportBranchState();
}

class _SettlementreportBranchState extends State<SettlementreportBranch> {
  final ScrollController verticalScrollCT = ScrollController();
  String? _userRegion;
  List<Map<String, String>> _assignedRegions = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  String get _effectiveRegion =>
      _selectedRegionName.isNotEmpty
          ? _selectedRegionName
          : (_selectedRegionId.isNotEmpty
              ? _selectedRegionId
              : (_userRegion ?? widget.regionId));

  String get _effectiveRegionId =>
      _selectedRegionId.isNotEmpty
          ? _selectedRegionId
          : widget.regionId;

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.regionId;
    _selectedRegionName = widget.regionName ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      _userRegion = prefs.getString('region') ?? widget.regionId;
      if (!mounted) return;
      final settlementProvider =
          Provider.of<SettlementReportProviderBM>(context, listen: false);
      settlementProvider.searchController.removeListener(_onSearchChanged);
      settlementProvider.searchController.addListener(_onSearchChanged);
      await _loadAssignedRegions();
    });
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId.isNotEmpty ? widget.regionId : (prefs.getString('regionId') ?? '');
      if (singleRegion.isNotEmpty) {
        names = [singleRegion];
        ids = [singleId];
      }
    }

    if (names.isEmpty || names.length <= 1) {
      try {
        final phone = prefs.getString('phoneNumber') ?? '';
        if (phone.isNotEmpty) {
          final snap = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
              .where('STAFF_JOB_ROLE', isEqualTo: 'Branch Manager')
              .limit(1)
              .get();
          if (snap.docs.isNotEmpty) {
            final data = snap.docs.first.data();
            List<String> fetchedNames = [];
            if (data['STAFF_REGION'] is List) {
              fetchedNames = (data['STAFF_REGION'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION'] != null &&
                data['STAFF_REGION'].toString().isNotEmpty) {
              fetchedNames = data['STAFF_REGION']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            List<String> fetchedIds = [];
            if (data['STAFF_REGION_ID'] is List) {
              fetchedIds = (data['STAFF_REGION_ID'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION_ID'] != null &&
                data['STAFF_REGION_ID'].toString().isNotEmpty) {
              fetchedIds = data['STAFF_REGION_ID']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            if (fetchedNames.isNotEmpty) {
              names = fetchedNames;
              ids = fetchedIds;
              await prefs.setStringList('bmRegionNames', names);
              await prefs.setStringList('bmRegionIds', ids);
            }
          }
        }
      } catch (e) {
        debugPrint("Error fetching regions in settlementreport_branch: $e");
      }
    }

    List<Map<String, String>> regions = [];
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final id = (i < ids.length && ids[i].trim().isNotEmpty) ? ids[i].trim() : name;
      regions.add({
        'name': name,
        'id': id,
      });
    }

    if (regions.isEmpty) {
      final fallbackName = widget.regionName ?? prefs.getString('region') ?? '';
      final fallbackId = widget.regionId.isNotEmpty ? widget.regionId : (prefs.getString('regionId') ?? '');
      if (fallbackName.isNotEmpty || fallbackId.isNotEmpty) {
        regions.add({
          'name': fallbackName.isNotEmpty ? fallbackName : fallbackId,
          'id': fallbackId.isNotEmpty ? fallbackId : fallbackName,
        });
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (_selectedRegionName.isEmpty && regions.isNotEmpty) {
          final match = regions.firstWhere(
            (r) => (widget.regionId.isNotEmpty && r['id'] == widget.regionId) ||
                   (widget.regionName != null && widget.regionName!.isNotEmpty && r['name'] == widget.regionName),
            orElse: () => regions.first,
          );
          _selectedRegionName = match['name'] ?? '';
          _selectedRegionId = match['id'] ?? '';
        }
      });

      final settlementProvider =
          Provider.of<SettlementReportProviderBM>(context, listen: false);

      settlementProvider.setSelectedRouteNo(null);
      settlementProvider.setSelectedStaff(null);
      await settlementProvider.resetAndFetchPendingTaskProvider(
        userRegion: _effectiveRegion,
        userRegionId: _effectiveRegionId,
      );
    }
  }

  Future<void> _onRegionSelected(Map<String, String> region) async {
    final newId = region['id'] ?? '';
    final newName = region['name'] ?? '';
    if (_selectedRegionId == newId && _selectedRegionName == newName) {
      return;
    }
    setState(() {
      _selectedRegionId = newId;
      _selectedRegionName = newName;
    });

    final settlementProvider =
        Provider.of<SettlementReportProviderBM>(context, listen: false);

    // Reset route and staff selections when region changes
    settlementProvider.setSelectedRouteNo(null);
    settlementProvider.setSelectedStaff(null);

    // Fetch routes strictly for the selected region
    await settlementProvider.setToRouteList(_selectedRegionId, _selectedRegionName);

    // Fetch staff list for the new region if staff type is selected
    if (settlementProvider.selectedStaffType != null &&
        settlementProvider.selectedStaffType!.isNotEmpty) {
      await settlementProvider.fetchStaffList(
        region: _effectiveRegion,
        staffJobRole: settlementProvider.selectedStaffType,
      );
    }

    // Fetch settlements for the selected region
    await settlementProvider.fetchSettlements(
      isRefresh: true,
      regionId: _effectiveRegion,
    );
  }

  void _onSearchChanged() {
    if (mounted) {
      Provider.of<SettlementReportProviderBM>(context, listen: false)
          .applySearchFromController();
    }
  }

  @override
  void dispose() {
    verticalScrollCT.dispose();
    super.dispose();
  }

  Widget _buildSummaryCard({
    required String title,
    required double amount,
    required double width,
  }) {
    return Container(
      height: 60,
      width: width > 1200 ? width / 7.5 : 180,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text_Widget(
            text: title,
            fontSize: 10,
            fontweight: wt400,
            color: grey5454,
          ),
          sizedBoxHT4,
          Text_Widget(
            text: NumberFormat("#,##0.00").format(amount),
            fontSize: 14,
            fontweight: wt700,
            color: blue3F9D,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   final provider = Provider.of<SettlementReportProviderBM>(context, listen: false);
    //   provider.fetchRegions();
    //   provider.fetchSettlements(isRefresh: true);
    //   provider.fetchTotalDocCount();
    // });

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          // leading: InkWell(
          //   onTap: () {
          //     back(context);
          //   },
          //   child: const Icon(Icons.keyboard_arrow_left_sharp),
          // ),
          title: Text(
            "Settlement Report",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: black1111,
            ),
          ),
        ),
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [

              // Consumer<SettlementReportProviderBM>(
              //   builder: (context, provider, child) {
              //     if (provider.isRegionsLoading) {
              //       return const Center(child: CircularProgressIndicator());
              //     }
              //
              //     List<String> regionTabs = ['All'];
              //     regionTabs.addAll(
              //         provider.regionsListForFM.map((region) => region.regionName).toList()
              //     );
              //
              //     return CustomTabBarForBranch(
              //       tabs: regionTabs,
              //       onTabChanged: (selectedTab) {
              //         print("Selected tab: $selectedTab");
              //       },
              //       initialTab: 'All',
              //     );
              //   },
              // ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: cl000000.withOpacity(0.05),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Consumer<SettlementReportProviderBM>(
                  builder: (context, value, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Summary Cards Row
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildSummaryCard(
                                title: "Sales by Card(AED)",
                                amount: value.settlements.fold(
                                    0.0, (sum, item) => sum + item.salesByCard),
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Sales by Cash(AED)",
                                amount: value.settlements.fold(
                                    0.0, (sum, item) => sum + item.salesByCash),
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Received Amount(AED)",
                                amount: value.settlements.fold(
                                    0.0, (sum, item) => sum + item.cashReceived),
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Credit Amount(AED)",
                                amount: value.settlements.fold(
                                    0.0, (sum, item) => sum + item.credit),
                                width: width,
                              ),
                              const SizedBox(width: 12),
                              _buildSummaryCard(
                                title: "Excess Amount(AED)",
                                amount: value.settlements.fold(
                                    0.0, (sum, item) => sum + item.excessAmount),
                                width: width,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Filters Row (Aligned with BM Home Page Reports standard)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.start,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                CustomSearchField(
                                  width: 250,
                                  controller: value.searchController,
                                  hintText: 'Search Here',
                                ),
                                if (_assignedRegions.isNotEmpty)
                                  CustomDropdownButton(
                                    options: _assignedRegions
                                        .map((e) => e['name'] ?? '')
                                        .where((e) => e.isNotEmpty)
                                        .toList(),
                                    initialValue: _selectedRegionName.isNotEmpty
                                        ? _selectedRegionName
                                        : null,
                                    hintText: "Region",
                                    width: 150,
                                    onSelected: (String val) {
                                      final match = _assignedRegions.firstWhere(
                                        (r) => r['name'] == val,
                                        orElse: () => {'name': val, 'id': val},
                                      );
                                      _onRegionSelected(match);
                                    },
                                    onChanged: (String val) {
                                      final match = _assignedRegions.firstWhere(
                                        (r) => r['name']?.toLowerCase() == val.trim().toLowerCase(),
                                        orElse: () => {},
                                      );
                                      if (match.isNotEmpty) {
                                        _onRegionSelected(match);
                                      }
                                    },
                                  ),
                                SizedBox(
                                  width: 240,
                                  child: AppDateButton(
                                    fromDate: value.startSettlementDate,
                                    toDate: value.endSettlementDate,
                                    onDateRangeSelected: (start, end) {
                                      if (start == null && end == null) {
                                        value.setFilterFromDate(null);
                                        value.setFilterToDate(null);
                                      } else {
                                        value.setFilterFromDate(start);
                                        value.setFilterToDate(end ?? start);
                                      }
                                      value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                    },
                                    onClear: () {
                                      value.setFilterFromDate(null);
                                      value.setFilterToDate(null);
                                      value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                    },
                                  ),
                                ),
                                CustomDropdownButton(
                                  options: value.routeByRegionList,
                                  initialValue: value.selectedRouteNo,
                                  hintText: "Route",
                                  width: 120,
                                  onSelected: (String val) {
                                    value.setSelectedRouteNo(val);
                                    value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                  },
                                  onChanged: (String val) {
                                    if (val.isEmpty) {
                                      value.setSelectedRouteNo(null);
                                      value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                    }
                                  },
                                ),
                                CustomDropdownButton(
                                  options: value.staffTypeList,
                                  initialValue: value.selectedStaffType != null &&
                                          value.selectedStaffType!.isNotEmpty &&
                                          value.selectedStaffType != "Staff Type" &&
                                          value.selectedStaffType != "Select Staff Type" &&
                                          value.selectedStaffType != "All"
                                      ? value.selectedStaffType
                                      : null,
                                  hintText: "Staff Type",
                                  width: 140,
                                  onSelected: (String val) async {
                                    await value.setSelectedStaffType(val, regionId: _effectiveRegion);
                                    value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                  },
                                  onChanged: (String val) async {
                                    if (val.isEmpty) {
                                      await value.setSelectedStaffType(null, regionId: _effectiveRegion);
                                      value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                    }
                                  },
                                ),
                                CustomDropdownButton(
                                  options: value.staffList,
                                  initialValue: value.selectedStaff,
                                  hintText: "Staff",
                                  width: 160,
                                  onSelected: (String val) {
                                    value.setSelectedStaff(val);
                                    value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                  },
                                  onChanged: (String val) {
                                    if (val.isEmpty) {
                                      value.setSelectedStaff(null);
                                      value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                    }
                                  },
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SearchButton(
                                      onTap: () {
                                        value.fetchSettlements(isRefresh: true, regionId: _effectiveRegion);
                                      },
                                    ),
                                    sizedBoxWT12,
                                    RefreshButton(
                                      onTap: () {
                                        value.resetAndFetchPendingTaskProvider(
                                          userRegion: _effectiveRegion,
                                          userRegionId: _effectiveRegionId,
                                        );
                                      },
                                    ),
                                    sizedBoxWT12,
                                    ExcelDownloadButton(
                                      isLoading: value.isDownloadingSettlementExcel,
                                      progress: value.settlementExcelProgress,
                                      onTap: () {
                                        value.downloadSettlementReportExcel(
                                          context,
                                          _effectiveRegionId,
                                          _effectiveRegion,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  height: height / 1.2,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                        "Route",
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
                                      width: width / 6,
                                      child: Text(
                                        "Staff Name",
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
                                        "Staff Type",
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
                                        "Total Sales Amount",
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
                                        "Total Received Amount",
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
                                        "Sales by Card",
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
                                        "Corporate Customer",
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
                                        "Sales by Cash",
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
                                        "Sales by Coupon",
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
                                        "Sales By Credit",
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
                                        "Bottle Loss",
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
                                        "Deposit Return",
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
                                        "Coupon Book Sale",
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
                                        "Shortage",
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
                                        "Received Amount",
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
                                        "Receivable Amount",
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
                                        "Credit",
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
                                        "Online",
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
                                        "Excess Amount",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    // SizedBox(
                                    //   width: width / 5.5,
                                    //   child: Text(
                                    //     "Credit Party",
                                    //     style: GoogleFonts.poppins(
                                    //       color: black1111,
                                    //       fontWeight: FontWeight.w500,
                                    //       fontSize: 12,
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),

                              Flexible(
                                fit: FlexFit.tight,
                                child: SingleChildScrollView(
                                  controller: verticalScrollCT,
                                  scrollDirection: Axis.vertical,
                                  child: Consumer<SettlementReportProviderBM>(
                                    builder: (context, provider, child) {
                                      if (provider.isLoading && provider.settlements.isEmpty) {
                                        return Container( height: height / 2,
                                            width: width,
                                            alignment: Alignment.center,
                                            child: const Center(child: CircularProgressIndicator()));
                                      }

                                      if (provider.settlements.isEmpty) {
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

                                      double totalSalesByCard = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCard);
                                      double totalSalesByCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCredit);
                                      double totalSalesByCash = provider.settlements.fold(0.0, (sum, item) => sum + item.salesByCash);
                                      double totalCredit = provider.settlements.fold(0.0, (sum, item) => sum + item.credit);

                                      return Column(
                                        children: [
                                          Table(
                                            columnWidths: {
                                              0: FixedColumnWidth(width / 20),
                                              1: FixedColumnWidth(width / 10),
                                              2: FixedColumnWidth(width / 8),
                                              3: FixedColumnWidth(width / 9),
                                              4: FixedColumnWidth(width / 9),
                                              5: FixedColumnWidth(width / 5.8),
                                              6: FixedColumnWidth(width / 6),
                                              7: FixedColumnWidth(width / 6),
                                              8: FixedColumnWidth(width / 6),
                                              9: FixedColumnWidth(width / 6),
                                              10: FixedColumnWidth(width / 6),
                                              11: FixedColumnWidth(width / 6),
                                              12: FixedColumnWidth(width / 6),
                                              13: FixedColumnWidth(width / 6),
                                              14: FixedColumnWidth(width / 6),
                                              15: FixedColumnWidth(width / 6),
                                              16: FixedColumnWidth(width / 6),
                                              17: FixedColumnWidth(width / 6),
                                              18: FixedColumnWidth(width / 6),
                                              19: FixedColumnWidth(width / 6),
                                              20: FixedColumnWidth(width / 6),
                                              21: FixedColumnWidth(width / 6),
                                              22: FixedColumnWidth(width / 6),
                                            },
                                            children: List.generate(provider.settlements.length, (index) {
                                              Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                              final settlement = provider.settlements[index];
                                              return TableRow(
                                                decoration: BoxDecoration(color: colorRow),
                                                children: [
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.center,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Text(
                                                          "${provider.pageSize * (provider.currentPageIndex - 1) + index + 1}",

                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Consumer<SettlementReportProviderBM>(
                                                          builder: (context, value100, child) {
                                                            return Text(
                                                              value100.outputDateFormat.format(settlement.addedDate),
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
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.addedTime,
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.routeNumber.join(", "),
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.cashier,
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.salesman,
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.staffType,
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding:
                                                        const EdgeInsets.only(left: 20),
                                                        child: Text(
                                                          (settlement.totalSalesAmount?? 0).toStringAsFixed(2),
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding:
                                                        const EdgeInsets.only(left: 20),
                                                        child: Text(
                                                          (settlement.cashReceived?? 0).toStringAsFixed(2),
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement.salesByCard.toString(),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                settlement.salesByCardCount.toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight: FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement.salesByCredit.toString(),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                settlement.salesByCreditCount.toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight: FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement.salesByCash.toString(),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                settlement.salesByCashCount.toString(),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight: FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: ((settlement.salesByCouponAmount?? 0).toStringAsFixed(2)),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.salesByCouponCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: (settlement
                                                                      .salesByCredit?? 0).toStringAsFixed(2),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.salesByCreditCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: (settlement
                                                                      .penalty?? 0).toStringAsFixed(2),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.PenaltyCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: (settlement
                                                                      .depositReturnedAmount?? 0).toStringAsFixed(2),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.depositReturnedCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: (settlement
                                                                      .couponBookSaleAmount?? 0).toStringAsFixed(2),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.couponBookSaleCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: (settlement
                                                                      .shortageAmount?? 0).toStringAsFixed(2),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Container(
                                                            width: width / 30,
                                                            height: height / 40,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                              BorderRadius.circular(5),
                                                              color: blueDBF3,
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                (settlement.shortageCount?? 0).toStringAsFixed(0),
                                                                style: GoogleFonts.poppins(
                                                                  color: blue2C3F,
                                                                  fontWeight:
                                                                  FontWeight.w600,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.cashReceived.toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Text(
                                                        settlement.receivableAmount.toString(),
                                                        style: GoogleFonts.poppins(
                                                          color: black1111,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Row(
                                                        children: [
                                                          RichText(
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: settlement.pendingAmount.toString(),
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight: wt500,
                                                                    color: black1111,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: ' AED',
                                                                  style: TextStyle(
                                                                    fontSize: 9,
                                                                    fontWeight: wt500,
                                                                    color: grey5454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  // TableCell(
                                                  //   child: Container(
                                                  //     alignment: Alignment.centerLeft,
                                                  //     height: height / 15,
                                                  //     child: Padding(
                                                  //       padding: const EdgeInsets.only(left: 20),
                                                  //       child: Text(
                                                  //         settlement.cashier,
                                                  //         style: GoogleFonts.poppins(
                                                  //           color: black1111,
                                                  //           fontWeight: FontWeight.w500,
                                                  //           fontSize: 12,
                                                  //         ),
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 5),
                                                        child: Row(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Flexible(
                                                              child: RichText(
                                                                text: TextSpan(
                                                                  children: [
                                                                    TextSpan(
                                                                      text: settlement.salesByOnline.toStringAsFixed(2),
                                                                      style: TextStyle(
                                                                        fontSize: 12,
                                                                        fontWeight: wt500,
                                                                        color: black1111,
                                                                      ),
                                                                    ),
                                                                    TextSpan(
                                                                      text: ' AED',
                                                                      style: TextStyle(
                                                                        fontSize: 9,
                                                                        fontWeight: wt500,
                                                                        color: grey5454,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(width: 5),
                                                            Container(
                                                              width: width / 30,
                                                              height: height / 40,
                                                              decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(5),
                                                                color: blueDBF3,
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  settlement.salesByOnlineCount.toStringAsFixed(0),
                                                                  style: GoogleFonts.poppins(
                                                                    color: blue2C3F,
                                                                    fontWeight: FontWeight.w600,
                                                                    fontSize: 12,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TableCell(
                                                    child: Container(
                                                      alignment: Alignment.centerLeft,
                                                      height: height / 15,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left: 20),
                                                        child: Text(
                                                          settlement.excessAmount.toStringAsFixed(2),
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                          ),
                                          if (provider.isLoading)
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Center(child: CircularProgressIndicator()),
                                            ),
                                          ///commented on 5/7/2025 ,don't remove
                                          // Row(
                                          //   children: [
                                          //     Container(
                                          //       width: width / 20,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 10,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 8,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 9,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 9,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCard.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCredit.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalSalesByCash.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 6,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: RichText(
                                          //         text: TextSpan(
                                          //           children: [
                                          //             TextSpan(
                                          //               text: totalCredit.toString(),
                                          //               style: TextStyle(
                                          //                 fontSize: 12,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //             TextSpan(
                                          //               text: ' AED',
                                          //               style: TextStyle(
                                          //                 fontSize: 9,
                                          //                 fontWeight: wt700,
                                          //                 color: blue2C3F,
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),
                                          //       ),
                                          //     ),
                                          //     Container(
                                          //       width: width / 5.5,
                                          //       alignment: Alignment.centerLeft,
                                          //       height: height / 20,
                                          //       color: blueDBF3,
                                          //       child: Text(
                                          //         "",
                                          //         style: GoogleFonts.poppins(
                                          //           color: black1111,
                                          //           fontWeight: FontWeight.w500,
                                          //           fontSize: 12,
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ],
                                          // ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const PaginationForSettlementWidget(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class DatePickersettlement extends StatelessWidget {
//   const DatePickersettlement();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: Colors.grey),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             offset: const Offset(0, 4),
//             blurRadius: 8,
//             spreadRadius: -2,
//           ),
//         ],
//       ),
//       child: Consumer<CashierProvider>(
//         builder: (context, dateProvider, _) => Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             GestureDetector(
//               onTap: () => _showDatePicker(context, dateProvider),
//               child: Text(
//                 dateProvider.selectedsettlementdate.isEmpty
//                     ? 'Today'
//                     : dateProvider.selectedsettlementdate,
//                 style: const TextStyle(fontSize: 14),
//               ),
//             ),
//             const SizedBox(width: 25),
//             const Icon(Icons.calendar_month),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _showDatePicker(
//       BuildContext context, CashierProvider dateProvider) async {
//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//
//     if (pickedDate != null) {
//       final formattedDate =
//           "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//       dateProvider.selectSettlementDate(formattedDate);
//       Provider.of<CashierSettlementProvider>(context, listen: false)
//           .setDateFilter(formattedDate);
//     }
//   }
// }

class DatePickersettlement extends StatelessWidget {
  const DatePickersettlement();

  @override
  Widget build(BuildContext context) {
    return Consumer<SettlementReportProviderBM>(
      builder: (context, dateProvider, _) => GestureDetector(
        onTap: () => _showDatePicker(context, dateProvider),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 8,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  dateProvider.selectedsettlementdate.isEmpty
                      ? 'Today'
                      : dateProvider.selectedsettlementdate,
                  style: const TextStyle(fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.calendar_month, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, SettlementReportProviderBM dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final day = pickedDate.day.toString().padLeft(2, '0');
      final month = pickedDate.month.toString().padLeft(2, '0');
      final year = pickedDate.year.toString();

      final formattedDate = "$day/$month/$year";

      dateProvider.selectSettlementDate(formattedDate);

      Provider.of<SettlementReportProviderBM>(context, listen: false)
          .setDateFilter(formattedDate);
    }
  }


}
class PaginationForSettlementWidget extends StatelessWidget {
  const PaginationForSettlementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Consumer<SettlementReportProviderBM>(
      builder: (context, provider, child) {
        int totalPages = (provider.totalDocs / provider.pageSize).ceil();
        int currentPage = provider.currentPageIndex;

        if (totalPages <= 0) {
          return const SizedBox.shrink();
        }

        List<Widget> pageNumbers = [];

        if (totalPages <= 5) {
          for (int i = 1; i <= totalPages; i++) {
            pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
          }
        } else {
          pageNumbers.add(_buildPageNumber(context, 1, currentPage, provider));

          if (currentPage > 3) {
            pageNumbers.add(_buildEllipsis());
          }

          int startPage = math.max(2, currentPage - 1);
          int endPage = math.min(totalPages - 1, currentPage + 1);

          for (int i = startPage; i <= endPage; i++) {
            if (i == 1) continue;
            pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
          }

          if (currentPage < totalPages - 2) {
            pageNumbers.add(_buildEllipsis());
          }

          pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, provider));
        }

        return Container(
          height: height / 12,
          padding: EdgeInsets.only(left: height / 97),
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Previous page button with loading indicator
              provider.isLoading && provider.loadingArrowDirection == 'previous'
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                ),
              )
                  : InkWell(
                onTap: () {
                  if (currentPage > 1 && !provider.isLoading) {
                    provider.loadingArrowDirection = 'previous';
                    provider.fetchSettlements(pageNumber: currentPage-1);
                  }
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 15,
                  color: currentPage > 1 && !provider.isLoading ? Colors.black : Colors.grey,
                ),
              ),
              const SizedBox(width: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: pageNumbers,
              ),
              const SizedBox(width: 20),
              // Next page button with loading indicator
              provider.isLoading && provider.loadingArrowDirection == 'next'
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                ),
              )
                  : InkWell(
                onTap: () {
                  if (currentPage < totalPages && !provider.isLoading) {
                    provider.loadingArrowDirection = 'next';
                    provider.fetchSettlements(pageNumber: currentPage+1,);
                  }
                },
                child: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 15,
                  color: currentPage < totalPages && !provider.isLoading ? Colors.black : Colors.grey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, CashierSettlementProvider provider) {
  //   print(pageNum+currentPage);
  //   bool isSelected = pageNum == currentPage;
  //
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 4.0),
  //     child: InkWell(
  //       onTap: () {
  //         if (pageNum != currentPage && !provider.isLoading) {
  //           provider.fetchSettlements(pageNumber: pageNum);
  //         }
  //       },
  //       child: Text(
  //         pageNum.toString(),
  //         style: TextStyle(
  //           fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
  //           color: isSelected ? const Color(0xffEE2724) : Colors.black,
  //           fontSize: 14,
  //         ),
  //       ),
  //     ),
  //   );
  // }
  Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, SettlementReportProviderBM provider) {
    print(pageNum+currentPage);
    bool isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: () {
          if (pageNum != currentPage && !provider.isLoading) {
            // if (pageNum == currentPage - 1) {
            //   provider.fetchPreviousPage();
            // } else if (pageNum == currentPage + 1) {
            //   provider.fetchNextPage();
            // } else {
            //   provider.fetchSettlements(isRefresh: true, pageNumber: pageNum);
            // }

            if(pageNum>currentPage) {
              for(int i =currentPage+1;i<=pageNum;i++,)
              provider.fetchSettlements(pageNumber: i);
            }else{
              provider.fetchSettlements(pageNumber:pageNum);
            }
          }
        },
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xffEE2724) : Colors.black,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("...", style: TextStyle(fontSize: 14)),
    );
  }
}



class CustomTabBarForBranch extends StatelessWidget {
  final List<String> tabs;
  final Function(String) onTabChanged;
  final String initialTab;

  const CustomTabBarForBranch({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialTab = 'All',
  });

  BoxDecoration _buildContainerDecoration({
    required BuildContext context,
    required bool isSelected,
  }) {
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
    return Consumer<SettlementReportProviderBM>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: tabs.map((tab) {
              bool isSelected = provider.selectedRegionTab == tab;
              return GestureDetector(
                onTap: () {
                  provider.selectRegionTab(tab);

                  if (tab == "All") {
                    provider.fetchSettlements(isRefresh: true);
                  } else {
                    String? regionId;
                    for (var region in provider.regionsListForFM) {
                      if (region.regionName == tab) {
                        regionId = region.regionId;
                        break;
                      }
                    }

                    if (regionId != null) {
                      provider.fetchSettlements(
                        isRefresh: true,
                        regionId: regionId,
                      );
                    } else {
                      print("Region not found: $tab");
                      provider.fetchSettlements(isRefresh: true);
                    }
                  }

                  onTabChanged(tab);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: _buildContainerDecoration(
                    context: context,
                    isSelected: isSelected,
                  ),
                  child: Text_Widget(
                    text: tab,
                    fontSize: 14,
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
  }
}

