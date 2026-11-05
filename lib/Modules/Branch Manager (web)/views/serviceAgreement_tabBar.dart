import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAggrementDetailsList.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreementforsalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreements_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/my_functions.dart';
import '../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../Salesman/controllers/serviceAgreementController.dart';
import '../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../Branch Controller/dashboardScreenProviderforBM.dart';

class ServiceAgreementTabBar extends StatefulWidget {
  final String userPhone;
  final String userRegionId;
  final String routeNumber;
  final String from;
  final String? regionName;
  final String? regionId;

  const ServiceAgreementTabBar({
    super.key,
    required this.userPhone,
    required this.userRegionId,
    required this.routeNumber,
    required this.from,
    this.regionName,
    this.regionId,
  });

  @override
  State<ServiceAgreementTabBar> createState() => _ServiceAgreementTabBarState();
}

class _ServiceAgreementTabBarState extends State<ServiceAgreementTabBar> {
  List<Map<String, String>> _assignedRegions = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  @override
  void initState() {
    super.initState();
    _selectedRegionId = (widget.regionId != null && widget.regionId!.isNotEmpty)
        ? widget.regionId!
        : widget.userRegionId;
    _selectedRegionName = widget.regionName ?? '';
    _loadAssignedRegions();
  }

  @override
  void didUpdateWidget(covariant ServiceAgreementTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((widget.regionId != null && widget.regionId != oldWidget.regionId) ||
        (widget.userRegionId != oldWidget.userRegionId) ||
        (widget.routeNumber != oldWidget.routeNumber) ||
        (widget.from != oldWidget.from)) {
      if (widget.regionId != null && widget.regionId!.isNotEmpty) {
        _selectedRegionId = widget.regionId!;
      } else if (widget.userRegionId.isNotEmpty) {
        _selectedRegionId = widget.userRegionId;
      }
      if (widget.regionName != null && widget.regionName!.isNotEmpty) {
        _selectedRegionName = widget.regionName!;
      }
      _loadAssignedRegions();
    }
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ??
          (widget.userRegionId.isNotEmpty
              ? widget.userRegionId
              : (prefs.getString('regionId') ?? ''));
      if (singleRegion.isNotEmpty || singleId.isNotEmpty) {
        if (singleRegion.isNotEmpty) names = [singleRegion];
        if (singleId.isNotEmpty) ids = [singleId];
      }
    }

    if (names.isEmpty || names.length <= 1) {
      try {
        final phone = (widget.userPhone.isNotEmpty
                ? widget.userPhone
                : (prefs.getString('phoneNumber') ?? ''))
            .trim();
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
        print("Error fetching regions in homeScreen: $e");
      }
    }

    List<Map<String, String>> regions = [];
    final Set<String> seenIds = {};
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final id = (i < ids.length && ids[i].trim().isNotEmpty) ? ids[i].trim() : name;
      if (name.isNotEmpty && !seenIds.contains(id)) {
        seenIds.add(id);
        regions.add({
          'name': name,
          'id': id,
        });
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (regions.isNotEmpty) {
          final prefRegionId = prefs.getString('regionId') ?? '';
          final prefRegionName = prefs.getString('region') ?? '';
          final targetId = _selectedRegionId.isNotEmpty
              ? _selectedRegionId
              : ((widget.regionId != null && widget.regionId!.isNotEmpty)
                  ? widget.regionId!
                  : (widget.userRegionId.isNotEmpty ? widget.userRegionId : prefRegionId));
          final targetName = _selectedRegionName.isNotEmpty
              ? _selectedRegionName
              : ((widget.regionName != null && widget.regionName!.isNotEmpty)
                  ? widget.regionName!
                  : prefRegionName);

          final matchById = regions.firstWhere(
            (r) => (r['id']?.isNotEmpty ?? false) && r['id'] == targetId,
            orElse: () => {},
          );
          if (matchById.isNotEmpty) {
            _selectedRegionId = matchById['id'] ?? '';
            _selectedRegionName = matchById['name'] ?? '';
          } else {
            final matchByName = regions.firstWhere(
              (r) =>
                  (r['name']?.isNotEmpty ?? false) && r['name'] == targetName,
              orElse: () => {},
            );
            if (matchByName.isNotEmpty) {
              _selectedRegionId = matchByName['id'] ?? '';
              _selectedRegionName = matchByName['name'] ?? '';
            } else {
              _selectedRegionId = regions.first['id'] ?? '';
              _selectedRegionName = regions.first['name'] ?? '';
            }
          }
        }
      });

      _fetchAgreementsAndCounts();
    }
  }

  void _onRegionSelected(Map<String, String> region) {
    if (_selectedRegionId == region['id'] &&
        _selectedRegionName == region['name']) {
      return;
    }
    setState(() {
      _selectedRegionName = region['name'] ?? '';
      _selectedRegionId = region['id'] ?? '';
    });

    _fetchAgreementsAndCounts();
  }

  void _fetchAgreementsAndCounts() {
    if (!mounted) return;
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);

    final effectiveRegionId = _selectedRegionId.isNotEmpty
        ? _selectedRegionId
        : widget.userRegionId;
    if (effectiveRegionId.isEmpty) return;

    final isDifferentRegion = widget.userRegionId.isNotEmpty &&
        effectiveRegionId != widget.userRegionId;
    final activeRoute = isDifferentRegion ? '' : widget.routeNumber;
    final activeFrom =
        (isDifferentRegion && widget.from != "ADMIN") ? "home" : widget.from;

    DateTime firstDate;
    DateTime endDate;
    if (homeProvider.serviceAgreementStartDate != null &&
        homeProvider.serviceAgreementEndDate != null) {
      final s = homeProvider.serviceAgreementStartDate!;
      final e = homeProvider.serviceAgreementEndDate!;
      firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
      endDate = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
    } else {
      DateTime day = DateTime.now();
      firstDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      homeProvider.initializeServiceAgreementDate(day);
    }

    final currentCategory =
        categoryProvider.selectedSalesManagerCategory.isNotEmpty
            ? categoryProvider.selectedSalesManagerCategory
            : "NEW";

    if (activeFrom == "ADMIN") {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchServiceAgreementsForAdmin(
        effectiveRegionId,
        activeRoute,
        currentCategory.toUpperCase(),
        firstDate,
        endDate,
      );
      categoryProvider.fetchServiceAgreementCountsForSalesManager(
        effectiveRegionId,
        firstDate,
        endDate,
        selectedRoute: (activeRoute == 'All' ||
                activeRoute == 'Route' ||
                activeRoute.isEmpty)
            ? null
            : activeRoute,
      );
    } else if (activeFrom == "home") {
      categoryProvider.fetchServiceAgreementsForSalesManager(
        effectiveRegionId,
        currentCategory.toUpperCase(),
        firstDate,
        endDate,
        page: 0,
        queryText: categoryProvider.agreementSearchController.text,
      );
      categoryProvider.fetchServiceAgreementCountsForSalesManager(
        effectiveRegionId,
        firstDate,
        endDate,
      );
    } else {
      categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
        effectiveRegionId,
        activeRoute,
        currentCategory.toUpperCase(),
        firstDate,
        endDate,
        page: 0,
        queryText: categoryProvider.agreementSearchController.text,
      );
      categoryProvider.fetchServiceAgreementCountsForSalesManager(
        effectiveRegionId,
        firstDate,
        endDate,
        selectedRoute: (activeRoute == 'All' ||
                activeRoute == 'Route' ||
                activeRoute.isEmpty)
            ? null
            : activeRoute,
      );
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    final effectiveRegionId =
        _selectedRegionId.isNotEmpty ? _selectedRegionId : widget.userRegionId;
    final isDifferentRegion = widget.userRegionId.isNotEmpty &&
        effectiveRegionId != widget.userRegionId;
    final activeRoute = isDifferentRegion ? '' : widget.routeNumber;
    final activeFrom =
        (isDifferentRegion && widget.from != "ADMIN") ? "home" : widget.from;

    await _showDateRangePickerDialog(
      context,
      dateProvider,
      categoryProvider,
      effectiveRegionId,
      activeRoute,
      activeFrom,
    );
  }

  Widget _buildRegionDropdown() {
    final List<Map<String, String>> dropdownRegions = [];
    final Set<String> seenIds = {};

    for (final r in _assignedRegions) {
      final id = r['id'] ?? '';
      final name = r['name'] ?? '';
      if (id.isNotEmpty && seenIds.add(id)) {
        dropdownRegions.add({'id': id, 'name': name.isNotEmpty ? name : id});
      }
    }

    if (_selectedRegionId.isNotEmpty && seenIds.add(_selectedRegionId)) {
      dropdownRegions.add({
        'id': _selectedRegionId,
        'name': _selectedRegionName.isNotEmpty
            ? _selectedRegionName
            : _selectedRegionId,
      });
    }

    final bool hasSelected =
        dropdownRegions.any((r) => r['id'] == _selectedRegionId);
    final String? currentValue =
        hasSelected && _selectedRegionId.isNotEmpty ? _selectedRegionId : null;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentValue,
          hint: Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 18, color: grey5454),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _selectedRegionName.isNotEmpty
                      ? _selectedRegionName
                      : "Region",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: grey5454,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: grey5454,
            size: 20,
          ),
          dropdownColor: whiteFFFF,
          borderRadius: BorderRadius.circular(14),
          items: dropdownRegions.map((region) {
            return DropdownMenuItem<String>(
              value: region['id'],
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 16, color: blue3F9D),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      region['name'] ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black0000,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (String? newRegionId) {
            if (newRegionId != null) {
              final selected = dropdownRegions.firstWhere(
                (r) => r['id'] == newRegionId,
                orElse: () => {'name': '', 'id': newRegionId},
              );
              _onRegionSelected(selected);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    final effectiveRegionId = _selectedRegionId.isNotEmpty
        ? _selectedRegionId
        : widget.userRegionId;
    final isDifferentRegion = widget.userRegionId.isNotEmpty &&
        effectiveRegionId != widget.userRegionId;
    final activeRoute = isDifferentRegion ? '' : widget.routeNumber;
    final activeFrom =
        (isDifferentRegion && widget.from != "ADMIN") ? "home" : widget.from;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (categoryProvider.countNewSA == 0 &&
          categoryProvider.countExtraSA == 0 &&
          categoryProvider.countReturnSA == 0 &&
          categoryProvider.countLostSA == 0 &&
          categoryProvider.countCancelSA == 0) {
        final start = homeProvider.serviceAgreementStartDate ?? DateTime.now();
        final end = homeProvider.serviceAgreementEndDate ?? DateTime.now();
        categoryProvider.fetchServiceAgreementCountsForSalesManager(
          effectiveRegionId,
          start,
          end,
          selectedRoute: (activeRoute == 'All' ||
                  activeRoute == 'Route' ||
                  activeRoute.isEmpty)
              ? null
              : activeRoute,
        );
      }
    });

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Service Agreements",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            widget.from == "ADMIN" ? back(context) : provider.backAgreement();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SalesManagerServiceAgreementScreenTabBar(
                    // onCategorySelected: (category) {
                    //   print("fromeisis" + from);
                    //   print("routenumbe" + routeNumber);
                    //   print("regionId" + userRegionId);
                    //   final dateProvider =
                    //       Provider.of<ServiceAgreementProviderForSalesMan>(
                    //           context,
                    //           listen: false);
                    //   DateTime day = DateTime.now();
                    //   DateTime firstDate =
                    //       DateTime(day.year, day.month, day.day);
                    //   DateTime endDate = DateTime(
                    //       day.year, day.month, day.day, 23, 59, 59, 999);
                    //   dateProvider.initializeServiceAgreementDate(day);
                    //   final smPro = Provider.of<SalesManagerMainProvider>(
                    //       context,
                    //       listen: false);
                    //   categoryProvider.setSalesManagerCategory(category);
                    //   smPro.selectedRoute = "All";
                    //   from == "home"
                    //       ? categoryProvider
                    //           .fetchServiceAgreementsForSalesManager(
                    //               userRegionId,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate)
                    //       : categoryProvider
                    //           .fetchServiceAgreementsForSalesManagerBMRoute(
                    //               userRegionId,
                    //               routeNumber,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate);
                    // },
                    onCategorySelected: (category) {
                      

                      final dateProvider =
                          Provider.of<ServiceAgreementProviderForSalesMan>(
                              context,
                              listen: false);
                      DateTime firstDate;
                      DateTime endDate;
                      if (dateProvider.serviceAgreementStartDate != null &&
                          dateProvider.serviceAgreementEndDate != null) {
                        final s = dateProvider.serviceAgreementStartDate!;
                        final e = dateProvider.serviceAgreementEndDate!;
                        firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
                        endDate =
                            DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                      } else {
                        DateTime day = DateTime.now();
                        firstDate =
                            DateTime(day.year, day.month, day.day, 0, 0, 0);
                        endDate = DateTime(
                            day.year, day.month, day.day, 23, 59, 59, 999);
                        dateProvider.initializeServiceAgreementDate(day);
                      }

                      final smPro = Provider.of<SalesManagerMainProvider>(
                          context,
                          listen: false);
                      categoryProvider.setSalesManagerCategory(category);
                      smPro.selectedRoute = "All";

                      if (activeFrom == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.fetchServiceAgreementsForAdmin(
                          effectiveRegionId,
                          activeRoute,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          effectiveRegionId,
                          firstDate,
                          endDate,
                          selectedRoute: (activeRoute == 'All' ||
                                  activeRoute == 'Route' ||
                                  activeRoute.isEmpty)
                              ? null
                              : activeRoute,
                        );
                      } else if (activeFrom == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                          effectiveRegionId,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                          page: 0,
                          queryText:
                              categoryProvider.agreementSearchController.text,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          effectiveRegionId,
                          firstDate,
                          endDate,
                        );
                      } else {
                        categoryProvider
                            .fetchServiceAgreementsForSalesManagerBMRoute(
                          effectiveRegionId,
                          activeRoute,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                          page: 0,
                          queryText:
                              categoryProvider.agreementSearchController.text,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          effectiveRegionId,
                          firstDate,
                          endDate,
                          selectedRoute: (activeRoute == 'All' ||
                                  activeRoute == 'Route' ||
                                  activeRoute.isEmpty)
                              ? null
                              : activeRoute,
                        );
                      }
                    },
                    ServiceNew: categoryProvider.countNewSA,
                    SerivceExtra: categoryProvider.countExtraSA,
                    ServiceReturn: categoryProvider.countReturnSA,
                    ServiceLost: categoryProvider.countLostSA,
                    ServiceCancel: categoryProvider.countCancelSA,
                  ),
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  if (widget.from != "ADMIN") ...[
                    SizedBox(
                      width: 200,
                      child: _buildRegionDropdown(),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: grey5454,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller:
                                  categoryProvider.agreementSearchController,
                              onChanged: (value) {
                                if (widget.from == "ADMIN") {
                                  final adminPro = Provider.of<AdminProvider>(
                                      context,
                                      listen: false);
                                  adminPro
                                      .searchServiceAgreementsForAdmin(value);
                                } else {
                                  categoryProvider
                                      .searchServiceAgreementsSalesManagerCustomers(
                                          value);
                                }
                              },
                              onFieldSubmitted: (value) {
                                if (widget.from == "ADMIN") {
                                  final adminPro = Provider.of<AdminProvider>(
                                      context,
                                      listen: false);
                                  adminPro
                                      .searchServiceAgreementsForAdmin(value);
                                } else {
                                  categoryProvider
                                      .searchServiceAgreementsSalesManagerCustomers(
                                          value);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Search Customer Name, Phone, Code / ID",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                                border: InputBorder.none,
                              ),
                              style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => _selectDate(context),
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: grey5454.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: blue3F9D,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            homeProvider.serviceAgreementDateTime.isNotEmpty
                                ? homeProvider.serviceAgreementDateTime
                                : "Select Date Range",
                            style: GoogleFonts.poppins(
                              color: homeProvider
                                      .serviceAgreementDateTime.isNotEmpty
                                  ? black0000
                                  : grey5454,
                              fontWeight: homeProvider
                                      .serviceAgreementDateTime.isNotEmpty
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      final query = categoryProvider
                          .agreementSearchController.text
                          .trim();
                      if (widget.from == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.searchServiceAgreementsForAdmin(query);
                      } else {
                        categoryProvider
                            .searchServiceAgreementsSalesManagerCustomers(
                                query);
                      }
                    },
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search,
                            color: whiteFFFF,
                            size: 20,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Search',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: whiteFFFF,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, smPro, _) {
                      return InkWell(
                        onTap: () {
                          categoryProvider.agreementSearchController.clear();
                          final now = DateTime.now();
                          homeProvider.initializeServiceAgreementDate(now);
                          smPro.selectRouteNumber("All");
                          categoryProvider
                              .filterServiceAgreementsRouteWise("All");

                          final startOfDay =
                              DateTime(now.year, now.month, now.day, 0, 0, 0);
                          final endOfDay = DateTime(
                              now.year, now.month, now.day, 23, 59, 59, 999);
                          final currentCategory =
                              categoryProvider.selectedSalesManagerCategory;

                          if (activeFrom == "ADMIN") {
                            final adminPro = Provider.of<AdminProvider>(context,
                                listen: false);
                            adminPro.fetchServiceAgreementsForAdmin(
                              effectiveRegionId,
                              activeRoute,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                            );
                          } else if (activeFrom == "home") {
                            categoryProvider
                                .fetchServiceAgreementsForSalesManager(
                              effectiveRegionId,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                            categoryProvider.fetchServiceAgreementCountsForSalesManager(
                              effectiveRegionId,
                              startOfDay,
                              endOfDay,
                            );
                          } else {
                            categoryProvider
                                .fetchServiceAgreementsForSalesManagerBMRoute(
                              effectiveRegionId,
                              activeRoute,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                            categoryProvider.fetchServiceAgreementCountsForSalesManager(
                              effectiveRegionId,
                              startOfDay,
                              endOfDay,
                              selectedRoute: (activeRoute == 'All' ||
                                      activeRoute == 'Route' ||
                                      activeRoute.isEmpty)
                                  ? null
                                  : activeRoute,
                            );
                          }
                        },
                        child: Container(
                            height: 48,
                            width: 48,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14),
                              border:
                                  Border.all(color: grey5454.withOpacity(0.3)),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.replay,
                                size: 22,
                                color: black0000,
                              ),
                            )),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              categoryProvider.isBackendServerNotFound
                  ? Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_off,
                                size: 64, color: Colors.redAccent),
                            const SizedBox(height: 16),
                            const Text(
                              "Backend server not found",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.redAccent,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Please ensure the backend server is running and try again.",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue0DED,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                              ),
                              onPressed: () {
                                _fetchAgreementsAndCounts();
                              },
                              icon: const Icon(Icons.refresh,
                                  color: Colors.white),
                              label: const Text(
                                "Retry",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : categoryProvider.isLoadingService
                      ? const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Expanded(
                          child: widget.from == "ADMIN"
                              ? ServiceAgreementForAdmin(context) // ← Admin list widget
                              : ServiceAgreementForSalesManagerBM(userPhone: widget.userPhone),
                        ),
              if (widget.from != "ADMIN" &&
                  !categoryProvider.isBackendServerNotFound &&
                  !categoryProvider.isLoadingService)
                SalesManagerPaginationWidget(
                  userRegionId: effectiveRegionId,
                  routeNumber: activeRoute,
                  from: activeFrom,
                )
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

class ServiceAgreementTabBarGM extends StatelessWidget {
  String userPhone;
  String userRegionId;
  String routeNumber;
  String from;
  ServiceAgreementTabBarGM(
      {super.key,
      required this.userPhone,
      required this.userRegionId,
      required this.routeNumber,
      required this.from});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    await _showDateRangePickerDialog(
      context,
      dateProvider,
      categoryProvider,
      userRegionId,
      routeNumber,
      from,
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (categoryProvider.countNewSA == 0 &&
          categoryProvider.countExtraSA == 0 &&
          categoryProvider.countReturnSA == 0 &&
          categoryProvider.countLostSA == 0 &&
          categoryProvider.countCancelSA == 0) {
        final start = homeProvider.serviceAgreementStartDate ?? DateTime.now();
        final end = homeProvider.serviceAgreementEndDate ?? DateTime.now();
        categoryProvider.fetchServiceAgreementCountsForSalesManager(
          userRegionId,
          start,
          end,
          selectedRoute: (routeNumber == 'All' ||
                  routeNumber == 'Route' ||
                  routeNumber.isEmpty)
              ? null
              : routeNumber,
        );
      }
    });

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Service Agreements",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SalesManagerServiceAgreementScreenTabBar(
                    // onCategorySelected: (category) {
                    //   print("fromeisis" + from);
                    //   print("routenumbe" + routeNumber);
                    //   print("regionId" + userRegionId);
                    //   final dateProvider =
                    //       Provider.of<ServiceAgreementProviderForSalesMan>(
                    //           context,
                    //           listen: false);
                    //   DateTime day = DateTime.now();
                    //   DateTime firstDate =
                    //       DateTime(day.year, day.month, day.day);
                    //   DateTime endDate = DateTime(
                    //       day.year, day.month, day.day, 23, 59, 59, 999);
                    //   dateProvider.initializeServiceAgreementDate(day);
                    //   final smPro = Provider.of<SalesManagerMainProvider>(
                    //       context,
                    //       listen: false);
                    //   categoryProvider.setSalesManagerCategory(category);
                    //   smPro.selectedRoute = "All";
                    //   from == "home"
                    //       ? categoryProvider
                    //           .fetchServiceAgreementsForSalesManager(
                    //               userRegionId,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate)
                    //       : categoryProvider
                    //           .fetchServiceAgreementsForSalesManagerBMRoute(
                    //               userRegionId,
                    //               routeNumber,
                    //               category.toUpperCase(),
                    //               firstDate,
                    //               endDate);
                    // },

                    onCategorySelected: (category) {
                      print("fromeisis$from");
                      print("routenumbe$routeNumber");
                      print("regionId$userRegionId");

                      final dateProvider =
                          Provider.of<ServiceAgreementProviderForSalesMan>(
                              context,
                              listen: false);
                      DateTime firstDate;
                      DateTime endDate;
                      if (dateProvider.serviceAgreementStartDate != null &&
                          dateProvider.serviceAgreementEndDate != null) {
                        final s = dateProvider.serviceAgreementStartDate!;
                        final e = dateProvider.serviceAgreementEndDate!;
                        firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
                        endDate =
                            DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                      } else {
                        DateTime day = DateTime.now();
                        firstDate =
                            DateTime(day.year, day.month, day.day, 0, 0, 0);
                        endDate = DateTime(
                            day.year, day.month, day.day, 23, 59, 59, 999);
                        dateProvider.initializeServiceAgreementDate(day);
                      }

                      final smPro = Provider.of<SalesManagerMainProvider>(
                          context,
                          listen: false);
                      categoryProvider.setSalesManagerCategory(category);
                      smPro.selectedRoute = "All";

                      if (from == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.fetchServiceAgreementsForAdmin(
                          userRegionId,
                          routeNumber,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          userRegionId,
                          firstDate,
                          endDate,
                          selectedRoute: (routeNumber == 'All' ||
                                  routeNumber == 'Route' ||
                                  routeNumber.isEmpty)
                              ? null
                              : routeNumber,
                        );
                      } else if (from == "home") {
                        categoryProvider.fetchServiceAgreementsForSalesManager(
                          userRegionId,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                          page: 0,
                          queryText:
                              categoryProvider.agreementSearchController.text,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          userRegionId,
                          firstDate,
                          endDate,
                        );
                      } else {
                        categoryProvider
                            .fetchServiceAgreementsForSalesManagerBMRoute(
                          userRegionId,
                          routeNumber,
                          category.toUpperCase(),
                          firstDate,
                          endDate,
                          page: 0,
                          queryText:
                              categoryProvider.agreementSearchController.text,
                        );
                        categoryProvider.fetchServiceAgreementCountsForSalesManager(
                          userRegionId,
                          firstDate,
                          endDate,
                          selectedRoute: (routeNumber == 'All' ||
                                  routeNumber == 'Route' ||
                                  routeNumber.isEmpty)
                              ? null
                              : routeNumber,
                        );
                      }
                    },
                    ServiceNew: categoryProvider.countNewSA,
                    SerivceExtra: categoryProvider.countExtraSA,
                    ServiceReturn: categoryProvider.countReturnSA,
                    ServiceLost: categoryProvider.countLostSA,
                    ServiceCancel: categoryProvider.countCancelSA,
                  ),
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: grey5454,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller:
                                  categoryProvider.agreementSearchController,
                              onChanged: (value) {
                                if (from == "ADMIN") {
                                  final adminPro = Provider.of<AdminProvider>(
                                      context,
                                      listen: false);
                                  adminPro
                                      .searchServiceAgreementsForAdmin(value);
                                } else {
                                  categoryProvider
                                      .searchServiceAgreementsSalesManagerCustomersGM(
                                          value);
                                }
                              },
                              onFieldSubmitted: (value) {
                                if (from == "ADMIN") {
                                  final adminPro = Provider.of<AdminProvider>(
                                      context,
                                      listen: false);
                                  adminPro
                                      .searchServiceAgreementsForAdmin(value);
                                } else {
                                  categoryProvider
                                      .searchServiceAgreementsSalesManagerCustomersGM(
                                          value);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "Search Customer Name, Phone, Code / ID",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                                border: InputBorder.none,
                              ),
                              style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => _selectDate(context),
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: grey5454.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: blue3F9D,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            homeProvider.serviceAgreementDateTime.isNotEmpty
                                ? homeProvider.serviceAgreementDateTime
                                : "Select Date Range",
                            style: GoogleFonts.poppins(
                              color: homeProvider
                                      .serviceAgreementDateTime.isNotEmpty
                                  ? black0000
                                  : grey5454,
                              fontWeight: homeProvider
                                      .serviceAgreementDateTime.isNotEmpty
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      final query = categoryProvider
                          .agreementSearchController.text
                          .trim();
                      if (from == "ADMIN") {
                        final adminPro =
                            Provider.of<AdminProvider>(context, listen: false);
                        adminPro.searchServiceAgreementsForAdmin(query);
                      } else {
                        categoryProvider
                            .searchServiceAgreementsSalesManagerCustomersGM(
                                query);
                      }
                    },
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search,
                            color: whiteFFFF,
                            size: 20,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Search',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: whiteFFFF,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, smPro, _) {
                      return InkWell(
                        onTap: () {
                          categoryProvider.agreementSearchController.clear();
                          final now = DateTime.now();
                          homeProvider.initializeServiceAgreementDate(now);
                          smPro.selectRouteNumber("All");
                          categoryProvider
                              .filterServiceAgreementsRouteWise("All");

                          final startOfDay =
                              DateTime(now.year, now.month, now.day, 0, 0, 0);
                          final endOfDay = DateTime(
                              now.year, now.month, now.day, 23, 59, 59, 999);
                          final currentCategory =
                              categoryProvider.selectedSalesManagerCategory;

                          if (from == "ADMIN") {
                            final adminPro = Provider.of<AdminProvider>(context,
                                listen: false);
                            adminPro.fetchServiceAgreementsForAdmin(
                              userRegionId,
                              routeNumber,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                            );
                            categoryProvider.fetchServiceAgreementCountsForSalesManager(
                              userRegionId,
                              startOfDay,
                              endOfDay,
                              selectedRoute: (routeNumber == 'All' ||
                                      routeNumber == 'Route' ||
                                      routeNumber.isEmpty)
                                  ? null
                                  : routeNumber,
                            );
                          } else if (from == "home") {
                            categoryProvider
                                .fetchServiceAgreementsForSalesManager(
                              userRegionId,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                            categoryProvider.fetchServiceAgreementCountsForSalesManager(
                              userRegionId,
                              startOfDay,
                              endOfDay,
                            );
                          } else {
                            categoryProvider
                                .fetchServiceAgreementsForSalesManagerBMRoute(
                              userRegionId,
                              routeNumber,
                              currentCategory.toUpperCase(),
                              startOfDay,
                              endOfDay,
                              page: 0,
                              queryText: "",
                            );
                            categoryProvider.fetchServiceAgreementCountsForSalesManager(
                              userRegionId,
                              startOfDay,
                              endOfDay,
                              selectedRoute: (routeNumber == 'All' ||
                                      routeNumber == 'Route' ||
                                      routeNumber.isEmpty)
                                  ? null
                                  : routeNumber,
                            );
                          }
                        },
                        child: Container(
                            height: 48,
                            width: 48,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14),
                              border:
                                  Border.all(color: grey5454.withOpacity(0.3)),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.replay,
                                size: 22,
                                color: black0000,
                              ),
                            )),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              categoryProvider.isBackendServerNotFound
                  ? Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_off,
                                size: 64, color: Colors.redAccent),
                            const SizedBox(height: 16),
                            const Text(
                              "Backend server not found",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.redAccent,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Please ensure the backend server is running and try again.",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue0DED,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                              ),
                              onPressed: () {
                                final now = DateTime.now();
                                final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                                final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                final currentCategory = categoryProvider.selectedSalesManagerCategory;
                                if (from == "home") {
                                  categoryProvider.fetchServiceAgreementsForSalesManager(
                                    userRegionId,
                                    currentCategory.toUpperCase(),
                                    startOfDay,
                                    endOfDay,
                                    page: 0,
                                  );
                                } else {
                                  categoryProvider.fetchServiceAgreementsForSalesManagerBMRoute(
                                    userRegionId,
                                    routeNumber,
                                    currentCategory.toUpperCase(),
                                    startOfDay,
                                    endOfDay,
                                    page: 0,
                                  );
                                }
                              },
                              icon: const Icon(Icons.refresh,
                                  color: Colors.white),
                              label: const Text(
                                "Retry",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : categoryProvider.isLoadingService
                      ? const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Expanded(
                          child: from == "ADMIN"
                              ? ServiceAgreementForAdmin(context) // ← Admin list widget
                              : ServiceAgreementForSalesManagerBM(userPhone: userPhone),
                        ),
              if (from != "ADMIN" &&
                  !categoryProvider.isBackendServerNotFound &&
                  !categoryProvider.isLoadingService)
                SalesManagerPaginationWidget(
                  userRegionId: userRegionId,
                  routeNumber: routeNumber,
                  from: from,
                )
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

Widget ServiceAgreementForAdmin(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  return Consumer<AdminProvider>(
    builder: (context, adminPro, child) {
      return adminPro.filterserviceAgreementsByAdmin.isNotEmpty
          ? ListView.builder(
              itemCount: adminPro.filterserviceAgreementsByAdmin.length,
              shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var item = adminPro.filterserviceAgreementsByAdmin[index];
                return InkWell(
                  onTap: () => adminPro.toggleServiceAgreement(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    margin: const EdgeInsets.only(bottom: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(7),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: item.customerName,
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: blue3F9D,
                            ),
                            Text_Widget(
                              text: item.agreementType,
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: item.buildingName,
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: '${item.totalPrice} AED',
                              fontSize: 12,
                              fontweight: FontWeight.w600,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(Icons.call_outlined, size: 14),
                            const SizedBox(width: 4),
                            Text_Widget(
                              text: item.customerPhone,
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.route_outlined, size: 14),
                            const SizedBox(width: 4),
                            Text_Widget(
                              text: item.route,
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                          ],
                        ),
                        if (item.isExpanded) ...[
                          sizedBoxHT10,
                          const Divider(thickness: 0.5),
                          Row(
                            children: [
                              const Icon(Icons.business, size: 14),
                              const SizedBox(width: 4),
                              Text_Widget(
                                text:
                                    '${item.buildingName} - ${item.buildingNumber}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            children: [
                              Text_Widget(
                                text: 'Floor: ${item.floor}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              const SizedBox(width: 10),
                              Text_Widget(
                                text: 'Room: ${item.roomNumber}',
                                fontSize: 11,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Text_Widget(
                            text:
                                'Date: ${DateFormat('dd/MM/yyyy').format(item.addedDate)}',
                            fontSize: 11,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                          sizedBoxHT5,
                          Text_Widget(
                            text: item.customerCode.trim().isNotEmpty
                                ? item.customerCode
                                : item.customerId,
                            fontSize: 11,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            )
          : Container(
              height: height / 2,
              alignment: Alignment.center,
              child: const Text_Widget(
                text: "No Agreements Found!",
                fontSize: 13,
                fontweight: FontWeight.w500,
              ),
            );
    },
  );
}

List<String> Servicename = [
  "Deposit",
  "Facilities",
  "Deposit",
];

Widget SalesMAnagerNewServiceAgreement(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<MainProvider>(
    builder: (context, provider, child) {
      return Consumer<MainProvider>(builder: (context57, provider, child) {
        return provider.serviceAgreementsBySalesManager.isNotEmpty
            ? ListView.builder(
                itemCount: provider.serviceAgreementsBySalesManager.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context58, index) {
                  var item = provider.serviceAgreementsBySalesManager[index];
                  return InkWell(
                    onTap: () {
                      provider.toggleExtra(index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          item.fiveGallonBottle.deposit != 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text:
                                            "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text:
                                            "${item.fiveGallonBottle.deposit * item.fiveGallonBottle.depositPrice} AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                )
                              : const SizedBox.shrink(),
                          item.fiveGallonBottle.facility != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                          text:
                                              "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                      Text_Widget(
                                          text: item.agreementType == "LOST"
                                              ? item
                                                  .fiveGallonBottle.depositPrice
                                                  .toString()
                                              : "0 AED",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                          item.products.values
                                  .where(
                                      (e) => e.productCategory == "Pet Bottles")
                                  .toList()
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: ListView.builder(
                                      itemCount: item.products.values
                                          .where((e) =>
                                              e.productCategory ==
                                              "Pet Bottles")
                                          .toList()
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var productItem = item.products.values
                                            .where((e) =>
                                                e.productCategory ==
                                                "Pet Bottles")
                                            .toList()[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 2),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                  text:
                                                      '${productItem.productName}(${productItem.quantity})',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                              Text_Widget(
                                                  text:
                                                      '${productItem.price * productItem.quantity} AED',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black)
                                            ],
                                          ),
                                        );
                                      }),
                                )
                              : const SizedBox.shrink(),
                          item.products.values
                                  .where(
                                      (e) => e.productCategory == "Accessories")
                                  .toList()
                                  .isNotEmpty
                              ? ListView.builder(
                                  itemCount: item.products.values
                                      .where((e) =>
                                          e.productCategory == "Accessories")
                                      .toList()
                                      .length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context5, int index) {
                                    var accessoriesItem = item.products.values
                                        .where((e) =>
                                            e.productCategory == "Accessories")
                                        .toList()[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                              text:
                                                  '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black),
                                          Text_Widget(
                                              text:
                                                  '${accessoriesItem.plans == "Sale" ? accessoriesItem.price * accessoriesItem.quantity : 0} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black)
                                        ],
                                      ),
                                    );
                                  })
                              : const SizedBox.shrink(),
                          // Expanded content
                          if (item.isExpanded)
                            Column(
                              children: [
                                sizedBoxHT10,
                                const Divider(
                                  color: Colors.grey,
                                  endIndent: 3,
                                  indent: 3,
                                  thickness: 0.5,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user 2.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: item.customerName,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.call_outlined,
                                      size: 18,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: item.customerPhone,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/corporate_fare.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text:
                                          "${item.buildingName} - ${item.buildingNumber}",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/Frame 15893.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.route,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/iconservice.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.floor,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/bed.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.roomNumber.isNotEmpty
                                              ? item.roomNumber
                                              : "",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT16,
                                Consumer<ServiceAgreementProviderForSalesMan>(
                                    builder:
                                        (context54, serviceProvider, child) {
                                  return serviceProvider.isGeneratePdf
                                      ? const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(
                                            color: blue2C3F,
                                          ))
                                      : InkWell(
                                          onTap: () async {
                                            print(
                                                "Agreement Type: ${item.agreementType}");
                                            serviceProvider.isLoadingPdf(true);
                                            await ServiceAgreementsPdfExportInDb
                                                .shareServiceAgreementPdfHome(
                                                    agreementType: item
                                                            .agreementType
                                                            .isNotEmpty
                                                        ? item.agreementType[
                                                                0] +
                                                            item.agreementType
                                                                .substring(1)
                                                                .toLowerCase()
                                                        : "",
                                                    customerData: item,
                                                    serviceProvider:
                                                        serviceProvider,
                                                    totalAmount:
                                                        item.totalPrice,
                                                    userPhone: '',
                                                    context: context);
                                          },
                                          child: Container(
                                            height: height / 19,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: Colors.black,
                                                  width: 0.5),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/images/export.png",
                                                  scale: 3,
                                                ),
                                                const SizedBox(
                                                  width: 7,
                                                ),
                                                Text_Widget(
                                                  text: "Share Agreement",
                                                  fontSize: 13,
                                                  fontweight: wt500,
                                                )
                                              ],
                                            ),
                                          ),
                                        );
                                })
                              ],
                            ),
                          sizedBoxHT10,
                          // InkWell(
                          //   onTap: () {
                          //     value.toggle();
                          //   },
                          //   child: Container(
                          //       margin: EdgeInsets.only(top: 8),
                          //       padding: const EdgeInsets.all(4),
                          //       width: width / 1.2,
                          //       alignment: Alignment.center,
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(16),
                          //         color: whitebar,
                          //       ),
                          //       child: Text_Widget(
                          //         text: value.isExpanded
                          //             ? 'Show Less'
                          //             : 'Show More',
                          //         fontSize: font9,
                          //         color: Colors.black,
                          //         fontweight: wt500,
                          //       )),
                          // ),
                        ],
                      ),
                    ),
                  );
                })
            : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text_Widget(
                      text: "No Agreements Found!",
                      fontSize: 13,
                      fontweight: FontWeight.w500,
                    ),
                    sizedBoxHT5,
                    // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                    sizedBoxHT15,
                  ],
                ),
              );
      });
    },
  );
}

Widget SalesMAnagerNewServiceAgreement2(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        const Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement3(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        const Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement4(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "40 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Lost",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        index == 0
                            ? RichText(
                                text: TextSpan(children: [
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " - ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: green34C7,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " = ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "0 AED",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ]))
                            : Row(
                                children: [
                                  Text_Widget(
                                      text: '1',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: Colors.black),
                                  const SizedBox(width: 10),
                                  const Text(" | ",
                                      style: TextStyle(color: Colors.grey)),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                      text: '-20 AED',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: redFF3B30),
                                ],
                              ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        const Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement5(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return Amount",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        const Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement6(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "6.5 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '13 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        const Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            const Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4.7,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "2",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

class SalesManagerServiceAgreementScreenTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const SalesManagerServiceAgreementScreenTabBar(
      {super.key,
      required this.onCategorySelected,
      required this.ServiceNew,
      required this.SerivceExtra,
      required this.ServiceReturn,
      required this.ServiceLost,
      required this.ServiceCancel});

  @override
  State<SalesManagerServiceAgreementScreenTabBar> createState() =>
      _SalesManagerServiceAgreementScreenTabBarState();
}

class _SalesManagerServiceAgreementScreenTabBarState
    extends State<SalesManagerServiceAgreementScreenTabBar> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  Widget _buildTabItem(String title, int count) {
    final bool isSelected = selectedCategory == title;
    return Expanded(
      child: InkWell(
        onTap: () => selectCategory(title),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: isSelected ? blue3F9D : greyF3F3,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text_Widget(
                  text: title,
                  fontSize: 12,
                  fontweight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? Colors.white : Colors.black,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color.fromARGB(40, 255, 255, 255)
                      : Colors.black.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text_Widget(
                  text: count.toString(),
                  fontSize: 11,
                  fontweight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        children: [
          _buildTabItem("New", widget.ServiceNew),
          sizedBoxWT10,
          _buildTabItem("Extra", widget.SerivceExtra),
          sizedBoxWT10,
          _buildTabItem("Return", widget.ServiceReturn),
          sizedBoxWT10,
          _buildTabItem("Lost", widget.ServiceLost),
          sizedBoxWT10,
          _buildTabItem("Cancel", widget.ServiceCancel),
        ],
      ),
    );
  }
}

Future<void> _showDateRangePickerDialog(
  BuildContext context,
  ServiceAgreementProviderForSalesMan dateProvider,
  MainProvider categoryProvider,
  String userRegionId,
  String routeNumber,
  String from,
) async {
  PickerDateRange? pickedRange =
      dateProvider.serviceAgreementStartDate != null &&
              dateProvider.serviceAgreementEndDate != null
          ? PickerDateRange(
              dateProvider.serviceAgreementStartDate!,
              dateProvider.serviceAgreementEndDate!,
            )
          : null;

  bool isManual = false;
  final DateFormat dFormat = DateFormat('dd/MM/yyyy');
  final TextEditingController startController = TextEditingController(
    text: dateProvider.serviceAgreementStartDate != null
        ? dFormat.format(dateProvider.serviceAgreementStartDate!)
        : "",
  );
  final TextEditingController endController = TextEditingController(
    text: dateProvider.serviceAgreementEndDate != null
        ? dFormat.format(dateProvider.serviceAgreementEndDate!)
        : "",
  );

  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isManual ? "Enter Dates" : "Select Date Range",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isManual ? Icons.calendar_today : Icons.edit,
                    color: blue3F9D,
                  ),
                  onPressed: () {
                    setState(() {
                      isManual = !isManual;
                    });
                  },
                ),
              ],
            ),
            content: SizedBox(
              width: 320,
              height: 350,
              child: isManual
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 20),
                        TextField(
                          controller: startController,
                          keyboardType: TextInputType.datetime,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                            DateInputFormatter(),
                          ],
                          decoration: InputDecoration(
                            labelText: "From Date (DD/MM/YYYY)",
                            hintText: "DD/MM/YYYY",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: endController,
                          keyboardType: TextInputType.datetime,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                            DateInputFormatter(),
                          ],
                          decoration: InputDecoration(
                            labelText: "To Date (DD/MM/YYYY)",
                            hintText: "DD/MM/YYYY",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    )
                  : SfDateRangePicker(
                      headerStyle: DateRangePickerHeaderStyle(
                        textStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      monthCellStyle: DateRangePickerMonthCellStyle(
                        blackoutDateTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        disabledDatesTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        leadingDatesTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        textStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        weekendTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        todayTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        trailingDatesTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        specialDatesTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      rangeSelectionColor: blue3F9D.withOpacity(0.1),
                      todayHighlightColor: blue3F9D,
                      selectionColor: blue3F9D,
                      startRangeSelectionColor: blue3F9D,
                      endRangeSelectionColor: blue3F9D,
                      rangeTextStyle: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                      ),
                      selectionMode: DateRangePickerSelectionMode.range,
                      initialSelectedRange: pickedRange ??
                          (dateProvider.serviceAgreementStartDate != null
                              ? PickerDateRange(
                                  dateProvider.serviceAgreementStartDate!,
                                  dateProvider.serviceAgreementEndDate ??
                                      dateProvider.serviceAgreementStartDate!,
                                )
                              : null),
                      minDate: DateTime(2020),
                      onSelectionChanged:
                          (DateRangePickerSelectionChangedArgs args) {
                        if (args.value is PickerDateRange) {
                          setState(() {
                            pickedRange = args.value;
                          });
                        }
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  final now = DateTime.now();
                  dateProvider.initializeServiceAgreementDate(now);
                  final firstDate =
                      DateTime(now.year, now.month, now.day, 0, 0, 0);
                  final endDate =
                      DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                  final currentCategory =
                      categoryProvider.selectedSalesManagerCategory;

                  if (from == "ADMIN") {
                    final adminPro =
                        Provider.of<AdminProvider>(context, listen: false);
                    adminPro.fetchServiceAgreementsForAdmin(
                      userRegionId,
                      routeNumber,
                      currentCategory.toUpperCase(),
                      firstDate,
                      endDate,
                    );
                    categoryProvider.fetchServiceAgreementCountsForSalesManager(
                      userRegionId,
                      firstDate,
                      endDate,
                      selectedRoute: (routeNumber == 'All' ||
                              routeNumber == 'Route' ||
                              routeNumber.isEmpty)
                          ? null
                          : routeNumber,
                    );
                  } else if (from == "home") {
                    categoryProvider.fetchServiceAgreementsForSalesManager(
                      userRegionId,
                      currentCategory.toUpperCase(),
                      firstDate,
                      endDate,
                      page: 0,
                      queryText:
                          categoryProvider.agreementSearchController.text,
                    );
                    categoryProvider.fetchServiceAgreementCountsForSalesManager(
                      userRegionId,
                      firstDate,
                      endDate,
                    );
                  } else {
                    categoryProvider
                        .fetchServiceAgreementsForSalesManagerBMRoute(
                      userRegionId,
                      routeNumber,
                      currentCategory.toUpperCase(),
                      firstDate,
                      endDate,
                      page: 0,
                      queryText:
                          categoryProvider.agreementSearchController.text,
                    );
                    categoryProvider.fetchServiceAgreementCountsForSalesManager(
                      userRegionId,
                      firstDate,
                      endDate,
                      selectedRoute: (routeNumber == 'All' ||
                              routeNumber == 'Route' ||
                              routeNumber.isEmpty)
                          ? null
                          : routeNumber,
                    );
                  }
                  Navigator.pop(context);
                },
                child: Text(
                  "Clear",
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  DateTime? start;
                  DateTime? end;

                  if (isManual) {
                    try {
                      List<String> d1 = startController.text.split('/');
                      List<String> d2 = endController.text.split('/');
                      start = DateTime(
                        int.parse(d1[2]),
                        int.parse(d1[1]),
                        int.parse(d1[0]),
                        0,
                        0,
                        0,
                      );
                      end = DateTime(
                        int.parse(d2[2]),
                        int.parse(d2[1]),
                        int.parse(d2[0]),
                        23,
                        59,
                        59,
                        999,
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Invalid date format! Use DD/MM/YYYY"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                  } else if (pickedRange != null &&
                      pickedRange!.startDate != null) {
                    final s = pickedRange!.startDate!;
                    final e = pickedRange!.endDate ?? s;
                    start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                    end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                  } else if (dateProvider.serviceAgreementStartDate != null) {
                    final s = dateProvider.serviceAgreementStartDate!;
                    final e = dateProvider.serviceAgreementEndDate ?? s;
                    start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                    end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                  }

                  if (start != null && end != null) {
                    if (start.isAfter(end)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Start date cannot be after end date"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    dateProvider.initializeServiceAgreementDateRange(
                        start, end);

                    final currentCategory =
                        categoryProvider.selectedSalesManagerCategory;
                    if (from == "ADMIN") {
                      final adminPro =
                          Provider.of<AdminProvider>(context, listen: false);
                      adminPro.fetchServiceAgreementsForAdmin(
                        userRegionId,
                        routeNumber,
                        currentCategory.toUpperCase(),
                        start,
                        end,
                      );
                      categoryProvider.fetchServiceAgreementCountsForSalesManager(
                        userRegionId,
                        start,
                        end,
                        selectedRoute: (routeNumber == 'All' ||
                                routeNumber == 'Route' ||
                                routeNumber.isEmpty)
                            ? null
                            : routeNumber,
                      );
                    } else if (from == "home") {
                      categoryProvider.fetchServiceAgreementsForSalesManager(
                        userRegionId,
                        currentCategory.toUpperCase(),
                        start,
                        end,
                        page: 0,
                        queryText:
                            categoryProvider.agreementSearchController.text,
                      );
                      categoryProvider.fetchServiceAgreementCountsForSalesManager(
                        userRegionId,
                        start,
                        end,
                      );
                    } else {
                      categoryProvider
                          .fetchServiceAgreementsForSalesManagerBMRoute(
                        userRegionId,
                        routeNumber,
                        currentCategory.toUpperCase(),
                        start,
                        end,
                        page: 0,
                        queryText:
                            categoryProvider.agreementSearchController.text,
                      );
                      categoryProvider.fetchServiceAgreementCountsForSalesManager(
                        userRegionId,
                        start,
                        end,
                        selectedRoute: (routeNumber == 'All' ||
                                routeNumber == 'Route' ||
                                routeNumber.isEmpty)
                            ? null
                            : routeNumber,
                      );
                    }
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(
                      color: blue3F9D, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

class SalesManagerPaginationWidget extends StatelessWidget {
  final String userRegionId;
  final String routeNumber;
  final String from;

  const SalesManagerPaginationWidget({
    super.key,
    required this.userRegionId,
    required this.routeNumber,
    required this.from,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<MainProvider, ServiceAgreementProviderForSalesMan>(
      builder: (context, mainPro, datePro, child) {
        final currentCategory = mainPro.selectedSalesManagerCategory;
        final start = datePro.serviceAgreementStartDate ?? DateTime.now();
        final end = datePro.serviceAgreementEndDate ?? DateTime.now();

        return FirestorePaginationWidget(
          totalDocCount: mainPro.serviceAgreementDocCount,
          pageSize: mainPro.serviceAgreementPageSize,
          currentPageIndex: mainPro.serviceAgreementCurrentPageIndex,
          isLoading: mainPro.isLoadingService,
          callType: currentCategory,
          onPageSelected: (pageIndex, callType) {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: pageIndex,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: pageIndex,
              );
            }
          },
          onPreviousPage: () {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex - 1,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex - 1,
              );
            }
          },
          onNextPage: (callType) {
            if (from == "home") {
              mainPro.fetchServiceAgreementsForSalesManager(
                userRegionId,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex + 1,
              );
            } else {
              mainPro.fetchServiceAgreementsForSalesManagerBMRoute(
                userRegionId,
                routeNumber,
                currentCategory.toUpperCase(),
                start,
                end,
                page: mainPro.serviceAgreementCurrentPageIndex + 1,
              );
            }
          },
        );
      },
    );
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll('/', '');
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
