import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/firestore_pagination_widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../Providers/branch_manager_provider.dart';
import '../../Widgets/Route DropDown.dart';
import 'Widgets/ExcessList.dart';
import 'Widgets/MissingList.dart';

class MissingAdjustmentAndExcessTabBar extends StatefulWidget {
  final String routeId;
  final String regionId;
  final String from;
  final String? regionName;

  MissingAdjustmentAndExcessTabBar({
    super.key,
    required this.routeId,
    required this.regionId,
    required this.from,
    this.regionName,
  });

  @override
  State<MissingAdjustmentAndExcessTabBar> createState() =>
      _MissingAdjustmentAndExcessTabBarState();
}

class _MissingAdjustmentAndExcessTabBarState
    extends State<MissingAdjustmentAndExcessTabBar> {
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  List<Map<String, String>> _assignedRegions = [];
  final TextEditingController _routeController = TextEditingController();

  @override
  void dispose() {
    _routeController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.regionId;
    _selectedRegionName = widget.regionName ?? '';
    _loadAssignedRegions();
  }

  @override
  void didUpdateWidget(covariant MissingAdjustmentAndExcessTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.regionId != widget.regionId ||
        oldWidget.regionName != widget.regionName) {
      _selectedRegionId = widget.regionId;
      _selectedRegionName = widget.regionName ?? '';
      _loadAssignedRegions();
    }
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId.isNotEmpty
          ? widget.regionId
          : (prefs.getString('regionId') ?? '');
      if (singleRegion.isNotEmpty || singleId.isNotEmpty) {
        if (singleRegion.isNotEmpty) names = [singleRegion];
        if (singleId.isNotEmpty) ids = [singleId];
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
        print("Error fetching regions in MissingAdjustmentAndExcessTabBar: $e");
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
              : (widget.regionId.isNotEmpty ? widget.regionId : prefRegionId);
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

      if (_selectedRegionId.isNotEmpty && widget.from != "route") {
        final provider =
            Provider.of<BranchManagerProvider>(context, listen: false);
        _routeController.clear();
        provider.selectedRouteForMiss = '';
        provider.selectRouteNumber('');
        if (provider.salesManagerRoutes.isEmpty ||
            provider.salesManagerRoutes.any((r) => !_routeMatchesSelectedRegion(r))) {
          provider.salesManagerRoutes.clear();
          provider.fetchRoutesForMissing(
            regionId: _selectedRegionId,
            regionName: _selectedRegionName,
          );
        }

        // Only fetch data if the resolved region changed from initial widget.regionId or data is not yet loaded/loading
        final bool regionChanged = widget.regionId.isNotEmpty && _selectedRegionId != widget.regionId;
        final bool notLoaded = provider.missingProductsList.isEmpty &&
            provider.excessProductsList.isEmpty &&
            !provider.isLoadingMissing;

        if (regionChanged || notLoaded) {
          _fetchDataForCurrentSelection(route: 'All');
        }
      }
    }
  }

  bool _routeMatchesSelectedRegion(RoutesForSalesManagerModel route) {
    final curId = _selectedRegionId.trim().toLowerCase();
    final curName = _selectedRegionName.trim().toLowerCase();
    if (curId.isEmpty && curName.isEmpty) return true;

    final routeRegionId = route.regionId.trim().toLowerCase();
    final routeRegionName = route.region.trim().toLowerCase();

    if (curId.isNotEmpty) {
      if (routeRegionId == curId || routeRegionName == curId) {
        return true;
      }
    }
    if (curName.isNotEmpty) {
      if (routeRegionName == curName || routeRegionId == curName) {
        return true;
      }
    }
    return false;
  }

  void _onRegionSelected(Map<String, String> region) async {
    final String newRegionId = region['id'] ?? '';
    final String newRegionName = region['name'] ?? '';

    if (_selectedRegionId == newRegionId &&
        _selectedRegionName == newRegionName) {
      return;
    }

    final provider = Provider.of<BranchManagerProvider>(context, listen: false);

    // Clear previously selected route and reset route filter immediately
    _routeController.clear();
    provider.selectedRouteForMiss = '';
    provider.selectRouteNumber('');
    provider.salesManagerRoutes.clear();
    provider.notifyListeners();

    setState(() {
      _selectedRegionName = newRegionName;
      _selectedRegionId = newRegionId;
    });

    // Reset data fetching for new region with route = 'All'
    _fetchDataForCurrentSelection(route: 'All');

    // Dynamically update the Route filter to display only routes belonging to that region
    await provider.fetchRoutesForMissing(
      regionId: newRegionId,
      regionName: newRegionName,
    );
  }

  void _fetchDataForCurrentSelection({String? route}) {
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);

    DateTime firstDate;
    DateTime endDate;
    if (provider.missingFromDateTime != null &&
        provider.missingToDateTime != null) {
      firstDate = provider.missingFromDateTime!;
      endDate = provider.missingToDateTime!;
    } else {
      DateTime day = DateTime.now();
      firstDate = DateTime(day.year, day.month, day.day);
      endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    }

    String category = provider.selectedRouteCategoryForMissingOrExcessAdjust;
    String subTab = provider.selectedShortageSubTab;
    String routeNumber = (route != null && route.isNotEmpty)
        ? route
        : (provider.selectedRouteForMiss.isNotEmpty
            ? provider.selectedRouteForMiss
            : 'All');

    if (widget.from == "home" || widget.from != "route") {
      if (category == "Missing") {
        provider.fetchMissingCountsRegion(
            firstDate, endDate, _selectedRegionId, "All");
        provider.fetchMissingProductsRegion(
          firstDate,
          endDate,
          _selectedRegionId,
          routeNumber,
          subTab,
        );
      } else {
        provider.fetchExcessProductsRegion(
          firstDate,
          endDate,
          _selectedRegionId,
          routeNumber,
        );
      }
    } else {
      if (category == "Missing") {
        provider.fetchMissingCounts(firstDate, endDate, widget.routeId, "All");
        provider.fetchMissingProducts(
          firstDate,
          endDate,
          widget.routeId,
          routeNumber,
          subTab,
        );
      } else {
        provider.fetchExcessProducts(
          firstDate,
          endDate,
          widget.routeId,
          routeNumber,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            widget.from == "admin" ? back(context) : provider.backMissing();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;
            final isMissing = selectedCategory == "Missing";
            final fromDate =
                isMissing ? value.missingFromDate : value.excessFromDate;
            final toDate = isMissing ? value.missingToDate : value.excessToDate;
            final dateText = (fromDate.isNotEmpty && toDate.isNotEmpty)
                ? "$fromDate - $toDate"
                : "Select Date Range";

            return Column(
              children: [

                Row(
                  children: [
                    Expanded(
                      child: CustomToggleSwitchForRoute(
                        categories: const ['Missing', 'Excess'],
                        selectedCategory: selectedCategory,
                        onCategorySelected: (category) {
                          if (category == "Missing" && value.isLoadingMissing)
                            return;
                          if (category == "Excess" && value.isLoadingExcess)
                            return;
                          if (category == "Missing") {
                            value.resetShortageToDefault();
                          }
                          value.setRouteCategoryForMissingOrExcessAdjust(
                              category);
                          DateTime firstDate;
                          DateTime endDate;
                          if (value.missingFromDateTime != null &&
                              value.missingToDateTime != null) {
                            firstDate = value.missingFromDateTime!;
                            endDate = value.missingToDateTime!;
                          } else {
                            DateTime day = DateTime.now();
                            firstDate = DateTime(day.year, day.month, day.day);
                            endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                          }
                          String routeNumber =
                              value.selectedRouteForMiss.isNotEmpty
                                  ? value.selectedRouteForMiss
                                  : 'All';
                          if (widget.from == "route") {
                            if (category == "Excess") {
                              value.fetchExcessProducts(firstDate, endDate,
                                  widget.routeId, routeNumber);
                            } else {
                              value.fetchMissingProducts(firstDate, endDate,
                                  widget.routeId, routeNumber, "Pending");
                            }
                          } else if (widget.from == "home") {
                            if (category == "Excess") {
                              value.fetchExcessProductsRegion(firstDate,
                                  endDate, _selectedRegionId, routeNumber);
                            } else {
                              value.fetchMissingProductsRegion(
                                  firstDate,
                                  endDate,
                                  _selectedRegionId,
                                  routeNumber,
                                  "Pending");
                            }
                          } else if (widget.from == "admin") {
                            if (category == "Excess") {
                              value.fetchExcessProducts(firstDate, endDate,
                                  widget.routeId, routeNumber);
                            } else {
                              value.fetchMissingProducts(firstDate, endDate,
                                  widget.routeId, routeNumber, "Pending");
                            }
                          }
                        },
                        onToggleIndexChanged: (index) {
                          value.setPageIndex;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () {
                        _showDateRangePickerDialog(
                          context,
                          value,
                          selectedCategory,
                          (DateTime start, DateTime end) {
                            String routeNumber =
                                value.selectedRouteForMiss.isNotEmpty
                                    ? value.selectedRouteForMiss
                                    : 'All';
                            if (widget.from == "route") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingCounts(
                                    start, end, widget.routeId, "All");
                                value.fetchMissingProducts(
                                  start,
                                  end,
                                  widget.routeId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProducts(
                                  start,
                                  end,
                                  widget.routeId,
                                  routeNumber,
                                );
                              }
                            } else if (widget.from == "home") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingCountsRegion(
                                    start, end, _selectedRegionId, "All");
                                value.fetchMissingProductsRegion(
                                  start,
                                  end,
                                  _selectedRegionId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProductsRegion(
                                  start,
                                  end,
                                  _selectedRegionId,
                                  routeNumber,
                                );
                              }
                            } else if (widget.from == "admin") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingProducts(
                                  start,
                                  end,
                                  widget.routeId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProducts(
                                  start,
                                  end,
                                  widget.routeId,
                                  routeNumber,
                                );
                              }
                            }
                          },
                        );
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: dateText,
                              fontSize: font13,
                              fontweight: wt400,
                              color: (fromDate.isNotEmpty && toDate.isNotEmpty)
                                  ? black0000
                                  : grey5454,
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: violet3F9D,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (widget.from != "route") ...[
                  sizedBoxHT15,
                  Consumer<BranchManagerProvider>(
                    builder: (context32, salesManagerPro, child) {
                      bool isFiltered = (salesManagerPro
                                  .selectedRouteForMiss !=
                              "All" &&
                          salesManagerPro.selectedRouteForMiss.isNotEmpty) ||
                          salesManagerPro.missingFromDateTime != null;
                      return Row(
                        children: [
                          if (_assignedRegions.isNotEmpty) ...[
                            Expanded(
                              child: Container(
                                height: 50,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _assignedRegions.any((r) => r['id'] == _selectedRegionId)
                                        ? _selectedRegionId
                                        : (_assignedRegions.isNotEmpty
                                            ? _assignedRegions.first['id']
                                            : null),
                                    isExpanded: true,
                                    hint: Text(
                                      "Region",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.black,
                                    ),
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    dropdownColor: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    onChanged: (String? newRegionId) {
                                      if (newRegionId != null) {
                                        final selected = _assignedRegions.firstWhere(
                                          (r) => r['id'] == newRegionId,
                                          orElse: () => {},
                                        );
                                        if (selected.isNotEmpty) {
                                          _onRegionSelected(selected);
                                        }
                                      }
                                    },
                                    items: _assignedRegions.map((region) {
                                      return DropdownMenuItem<String>(
                                        value: region['id'],
                                        child: Text(
                                          region['name'] ?? '',
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Container(
                              height: 50,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.white),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Builder(
                                builder: (context) {
                                  final regionRoutes = salesManagerPro.salesManagerRoutes.where((route) {
                                    if (route.routeName.trim().isEmpty ||
                                        route.routeName.trim().toLowerCase() == 'all') {
                                      return false;
                                    }
                                    if (_selectedRegionId.isNotEmpty ||
                                        _selectedRegionName.isNotEmpty) {
                                      if (!_routeMatchesSelectedRegion(route)) {
                                        return false;
                                      }
                                    }
                                    return true;
                                  }).toList();

                                  final List<String> uniqueRouteNames = [];
                                  final Set<String> seenNames = {};
                                  for (var r in regionRoutes) {
                                    final name = r.routeName.trim();
                                    if (name.isNotEmpty && !seenNames.contains(name)) {
                                      seenNames.add(name);
                                      uniqueRouteNames.add(name);
                                    }
                                  }

                                  final currentSelected = salesManagerPro.selectedRouteForMiss.trim();
                                  final String dropdownValue = (currentSelected.isNotEmpty &&
                                          currentSelected.toLowerCase() != 'all' &&
                                          uniqueRouteNames.contains(currentSelected))
                                      ? currentSelected
                                      : 'All';

                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: dropdownValue,
                                      isExpanded: true,
                                      hint: Text(
                                        "Route",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.black,
                                      ),
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      dropdownColor: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      onChanged: (String? newRoute) {
                                        if (newRoute == null) return;
                                        final isAll = newRoute == 'All' || newRoute.toLowerCase() == 'all';
                                        final routeToSelect = isAll ? '' : newRoute;
                                        _routeController.text = isAll ? '' : newRoute;
                                        salesManagerPro.selectedRouteForMiss = isAll ? 'All' : newRoute;
                                        salesManagerPro.selectRouteNumber(routeToSelect);
                                        _fetchDataForCurrentSelection(route: isAll ? 'All' : newRoute);
                                      },
                                      items: [
                                        DropdownMenuItem<String>(
                                          value: 'All',
                                          child: Text(
                                            "All Routes",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        ...uniqueRouteNames.map((name) {
                                          return DropdownMenuItem<String>(
                                            value: name,
                                            child: Text(
                                              name,
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                            ),
                                          );
                                        }),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          if (isFiltered) ...[
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: () {
                                salesManagerPro.clearMissingControllers();
                                salesManagerPro.clearExcessControllers();
                                salesManagerPro.selectedRouteForMiss = '';
                                salesManagerPro.selectRouteNumber('');
                                _routeController.clear();

                                _fetchDataForCurrentSelection(route: 'All');
                              },
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue3F9D,
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.replay,
                                  size: 24,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),  
                          ],
                          
                        ],
                      );
                    },
                  ),
                ],
                _getContentForSelectedCategoryForMissingOrExcess(
                    value.selectedRouteCategoryForMissingOrExcessAdjust,
                    widget.routeId,
                    context,
                    _selectedRegionId,
                    widget.from)
              ],
            );
          }),
        ));
  }
}

class MissingAdjustmentAndExcessTabBarGM extends StatelessWidget {
  String routeId;
  String regionId;
  String from;
  MissingAdjustmentAndExcessTabBarGM(
      {super.key,
      required this.routeId,
      required this.regionId,
      required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;
            final isMissing = selectedCategory == "Missing";
            final fromDate = isMissing ? value.missingFromDate : value.excessFromDate;
            final toDate = isMissing ? value.missingToDate : value.excessToDate;
            final dateText = (fromDate.isNotEmpty && toDate.isNotEmpty)
                ? "$fromDate - $toDate"
                : "Select Date Range";

            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomToggleSwitchForRoute(
                        categories: const ['Missing', 'Excess'],
                        selectedCategory: selectedCategory,
                        onCategorySelected: (category) {
                          if (category == "Missing" && value.isLoadingMissing) return;
                          if (category == "Excess" && value.isLoadingExcess) return;
                          if (category == "Missing") {
                            value.resetShortageToDefault();
                          }
                          value.setRouteCategoryForMissingOrExcessAdjust(category);
                          DateTime firstDate;
                          DateTime endDate;
                          if (value.missingFromDateTime != null && value.missingToDateTime != null) {
                            firstDate = value.missingFromDateTime!;
                            endDate = value.missingToDateTime!;
                          } else {
                            DateTime day = DateTime.now();
                            firstDate = DateTime(day.year, day.month, day.day);
                            endDate = firstDate.add(
                                const Duration(hours: 23, seconds: 59, minutes: 59));
                          }
                          String routeNumber = value.selectedRouteForMiss.isNotEmpty
                              ? value.selectedRouteForMiss
                              : 'All';
                          if (from == "route") {
                            if (category == "Excess") {
                              value.fetchExcessProducts(
                                  firstDate, endDate, routeId, routeNumber);
                            } else {
                              value.fetchMissingProducts(
                                  firstDate, endDate, routeId, routeNumber, "Pending");
                            }
                          } else if (from == "home") {
                            if (category == "Excess") {
                              value.fetchExcessProductsRegion(
                                  firstDate, endDate, regionId, routeNumber);
                            } else {
                              value.fetchMissingProductsRegion(
                                  firstDate, endDate, regionId, routeNumber, "Pending");
                            }
                          } else if (from == "admin") {
                            if (category == "Excess") {
                              value.fetchExcessProducts(
                                  firstDate, endDate, routeId, routeNumber);
                            } else {
                              value.fetchMissingProducts(
                                  firstDate, endDate, routeId, routeNumber, "Pending");
                            }
                          }
                        },
                        onToggleIndexChanged: (index) {
                          value.setPageIndex;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () {
                        _showDateRangePickerDialog(
                          context,
                          value,
                          selectedCategory,
                          (DateTime start, DateTime end) {
                            String routeNumber = value.selectedRouteForMiss.isNotEmpty
                                ? value.selectedRouteForMiss
                                : 'All';
                            if (from == "route") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingCounts(start, end, routeId, "All");
                                value.fetchMissingProducts(
                                  start,
                                  end,
                                  routeId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProducts(
                                  start,
                                  end,
                                  routeId,
                                  routeNumber,
                                );
                              }
                            } else if (from == "home") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingCountsRegion(start, end, regionId, "All");
                                value.fetchMissingProductsRegion(
                                  start,
                                  end,
                                  regionId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProductsRegion(
                                  start,
                                  end,
                                  regionId,
                                  routeNumber,
                                );
                              }
                            } else if (from == "admin") {
                              if (selectedCategory == "Missing") {
                                value.fetchMissingProducts(
                                  start,
                                  end,
                                  routeId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchExcessProducts(
                                  start,
                                  end,
                                  routeId,
                                  routeNumber,
                                );
                              }
                            }
                          },
                        );
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: dateText,
                              fontSize: font13,
                              fontweight: wt400,
                              color: (fromDate.isNotEmpty && toDate.isNotEmpty)
                                  ? black0000
                                  : grey5454,
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: violet3F9D,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                _getContentForSelectedCategoryForMissingOrExcess(
                    value.selectedRouteCategoryForMissingOrExcessAdjust,
                    routeId,
                    context,
                    regionId,
                    from)
              ],
            );
          }),
        ));
  }
}

class MissingAdjustmentAndExcessTabBarGmHome extends StatefulWidget {
  final String? regionId;
  final String? regionName;

  const MissingAdjustmentAndExcessTabBarGmHome({
    super.key,
    this.regionId,
    this.regionName,
  });

  @override
  State<MissingAdjustmentAndExcessTabBarGmHome> createState() =>
      _MissingAdjustmentAndExcessTabBarGmHomeState();
}

class _MissingAdjustmentAndExcessTabBarGmHomeState
    extends State<MissingAdjustmentAndExcessTabBarGmHome> {
  String _selectedRegionId = 'All';
  String _selectedRegionName = 'All Regions';
  List<Map<String, String>> _allRegions = [];
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _currentPageIndex = 0;
  static const int _pageSize = 15;

  @override
  void initState() {
    super.initState();
    if (widget.regionId != null && widget.regionId!.isNotEmpty) {
      _selectedRegionId = widget.regionId!;
    }
    if (widget.regionName != null && widget.regionName!.isNotEmpty) {
      _selectedRegionName = widget.regionName!;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadRegions();
      _fetchInitialData();
    });
  }

  @override
  void didUpdateWidget(covariant MissingAdjustmentAndExcessTabBarGmHome oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.regionId != widget.regionId ||
        oldWidget.regionName != widget.regionName) {
      if (widget.regionId != null && widget.regionId!.isNotEmpty) {
        _selectedRegionId = widget.regionId!;
      }
      if (widget.regionName != null && widget.regionName!.isNotEmpty) {
        _selectedRegionName = widget.regionName!;
      }
      _fetchInitialData();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadRegions() async {
    try {
      final List<Map<String, String>> loaded = [];
      final Set<String> seenIds = {};

      if (mounted) {
        final mainPro = Provider.of<MainProvider>(context, listen: false);
        if (mainPro.regions.isEmpty) {
          await mainPro.fetchRegionsForGM();
        }
        for (var r in mainPro.regions) {
          final name = (r['name'] ?? '').toString().trim();
          final id = (r['id'] ?? '').toString().trim();
          if (name.isNotEmpty &&
              id.isNotEmpty &&
              name.toLowerCase() != 'all' &&
              name.toLowerCase() != 'all regions' &&
              !seenIds.contains(id)) {
            seenIds.add(id);
            loaded.add({'name': name, 'id': id});
          }
        }
      }

      if (loaded.isEmpty) {
        final snap = await FirebaseFirestore.instance
            .collection('REGIONS')
            .orderBy('REGION_NAME')
            .get();

        for (var doc in snap.docs) {
          final data = doc.data();
          final name =
              (data['REGION_NAME'] ?? data['REGION'] ?? doc.id).toString().trim();
          final id = (data['REGION_ID'] ?? doc.id).toString().trim();
          if (name.isNotEmpty &&
              !seenIds.contains(id) &&
              name.toLowerCase() != 'all' &&
              name.toLowerCase() != 'all regions') {
            seenIds.add(id);
            loaded.add({'name': name, 'id': id});
          }
        }
      }

      if (mounted) {
        setState(() {
          _allRegions = loaded;
        });
      }
    } catch (e) {
      debugPrint("Error loading regions in GM: $e");
    }
  }

  void _fetchInitialData() {
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);
    if (_selectedRegionId == 'All' || _selectedRegionId.isEmpty) {
      if (provider.salesManagerRoutes.isEmpty) {
        provider.fetchRoutesForMissingGmHome();
      }
    } else {
      provider.fetchRoutesForMissing(
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
      );
    }

    if (provider.missingProductsList.isEmpty &&
        provider.excessProductsList.isEmpty &&
        !provider.isLoadingMissing) {
      _fetchDataForCurrentSelection(route: 'All');
    }
  }

  bool _routeMatchesSelectedRegion(RoutesForSalesManagerModel route) {
    final curId = _selectedRegionId.trim().toLowerCase();
    final curName = _selectedRegionName.trim().toLowerCase();
    if (curId.isEmpty && curName.isEmpty) return true;
    if (curId == 'all' || curName == 'all' || curName == 'all regions') return true;

    final routeRegionId = route.regionId.trim().toLowerCase();
    final routeRegionName = route.region.trim().toLowerCase();

    if (curId.isNotEmpty) {
      if (routeRegionId == curId || routeRegionName == curId) {
        return true;
      }
    }
    if (curName.isNotEmpty) {
      if (routeRegionName == curName || routeRegionId == curName) {
        return true;
      }
    }
    return false;
  }

  void _onRegionSelected(Map<String, String> region) async {
    final newRegionId = region['id'] ?? 'All';
    final newRegionName = region['name'] ?? 'All Regions';

    if (_selectedRegionId == newRegionId && _selectedRegionName == newRegionName) {
      return;
    }

    final provider = Provider.of<BranchManagerProvider>(context, listen: false);

    provider.selectedRouteForMiss = 'All';
    provider.selectRouteNumber('');
    provider.salesManagerRoutes.clear();
    provider.notifyListeners();

    setState(() {
      _selectedRegionId = newRegionId;
      _selectedRegionName = newRegionName;
      _currentPageIndex = 0;
    });

    if (newRegionId == 'All' || newRegionId.isEmpty) {
      await provider.fetchRoutesForMissingGmHome();
    } else {
      await provider.fetchRoutesForMissing(
        regionId: newRegionId,
        regionName: newRegionName,
      );
    }

    _fetchDataForCurrentSelection(route: 'All');
  }

  void _fetchDataForCurrentSelection({String? route}) {
    final provider = Provider.of<BranchManagerProvider>(context, listen: false);

    DateTime firstDate;
    DateTime endDate;
    if (provider.missingFromDateTime != null &&
        provider.missingToDateTime != null) {
      firstDate = provider.missingFromDateTime!;
      endDate = provider.missingToDateTime!;
    } else {
      DateTime day = DateTime.now();
      firstDate = DateTime(day.year, day.month, day.day);
      endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    }

    String category = provider.selectedRouteCategoryForMissingOrExcessAdjust;
    String subTab = provider.selectedShortageSubTab;
    String routeNumber = (route != null && route.isNotEmpty)
        ? route
        : (provider.selectedRouteForMiss.isNotEmpty
            ? provider.selectedRouteForMiss
            : 'All');

    final isAllRegions = _selectedRegionId == 'All' || _selectedRegionId.isEmpty;

    if (category == "Missing") {
      if (isAllRegions) {
        provider.fetchMissingCountsGM(firstDate, endDate, routeNumber);
        provider.fetchMissingProductsGmHome(firstDate, endDate, routeNumber, subTab);
      } else {
        provider.fetchMissingCountsRegion(firstDate, endDate, _selectedRegionId, routeNumber);
        provider.fetchMissingProductsRegion(
            firstDate, endDate, _selectedRegionId, routeNumber, subTab);
      }
    } else {
      if (isAllRegions) {
        provider.fetchExcessProductsGmHome(firstDate, endDate, routeNumber);
      } else {
        provider.fetchExcessProductsRegion(
            firstDate, endDate, _selectedRegionId, routeNumber);
      }
    }
  }

  void _resetFilters(BranchManagerProvider salesManagerPro) {
    salesManagerPro.clearMissingControllers();
    salesManagerPro.clearExcessControllers();
    salesManagerPro.selectedRouteForMiss = 'All';
    salesManagerPro.selectRouteNumber('');
    _searchController.clear();
    _searchQuery = '';
    _currentPageIndex = 0;

    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

    salesManagerPro.missingFromDateTime = firstDate;
    salesManagerPro.missingToDateTime = endDate;
    salesManagerPro.missingFromDate = outputDateFormat.format(firstDate);
    salesManagerPro.missingToDate = outputDateFormat.format(endDate);
    salesManagerPro.excessFromDateTime = firstDate;
    salesManagerPro.excessToDateTime = endDate;
    salesManagerPro.excessFromDate = outputDateFormat.format(firstDate);
    salesManagerPro.excessToDate = outputDateFormat.format(endDate);

    setState(() {
      _selectedRegionId = 'All';
      _selectedRegionName = 'All Regions';
    });

    salesManagerPro.fetchRoutesForMissingGmHome();

    String category = salesManagerPro.selectedRouteCategoryForMissingOrExcessAdjust;
    String subTab = salesManagerPro.selectedShortageSubTab;

    if (category == "Missing") {
      salesManagerPro.fetchMissingProductsGmHome(firstDate, endDate, "All", subTab);
      salesManagerPro.fetchMissingCountsGM(firstDate, endDate, "All");
    } else {
      salesManagerPro.fetchExcessProductsGmHome(firstDate, endDate, "All");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            try {
              final dashboardProvider =
                  Provider.of<DashboardScreenProviderForGM>(context, listen: false);
              if (dashboardProvider.showMissingAdjustment == true) {
                dashboardProvider.backMissingAdjustment();
                return;
              }
            } catch (_) {}
            if (Navigator.of(context).canPop()) {
              back(context);
            }
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Consumer<BranchManagerProvider>(
              builder: (context58, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;
            final isMissing = selectedCategory == "Missing";
            final fromDate =
                isMissing ? value.missingFromDate : value.excessFromDate;
            final toDate = isMissing ? value.missingToDate : value.excessToDate;
            final dateText = (fromDate.isNotEmpty && toDate.isNotEmpty)
                ? "$fromDate - $toDate"
                : "Select Date Range";

            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomToggleSwitchForRoute(
                        categories: const ['Missing', 'Excess'],
                        selectedCategory: selectedCategory,
                        onCategorySelected: (category) {
                          if (category == "Missing" && value.isLoadingMissing) return;
                          if (category == "Excess" && value.isLoadingExcess) return;

                          setState(() {
                            _currentPageIndex = 0;
                          });

                          DateTime firstDate;
                          DateTime endDate;
                          if (value.missingFromDateTime != null &&
                              value.missingToDateTime != null) {
                            firstDate = value.missingFromDateTime!;
                            endDate = value.missingToDateTime!;
                          } else {
                            DateTime day = DateTime.now();
                            firstDate = DateTime(day.year, day.month, day.day);
                            endDate = firstDate.add(
                                const Duration(hours: 23, seconds: 59, minutes: 59));
                          }
                          String routeNumber = value.selectedRouteForMiss.isNotEmpty
                              ? value.selectedRouteForMiss
                              : 'All';

                          final isAllRegions =
                              _selectedRegionId == 'All' || _selectedRegionId.isEmpty;

                          if (category == "Missing") {
                            value.resetShortageToDefault();
                            value.setRouteCategoryForMissingOrExcessAdjust(category);
                            if (isAllRegions) {
                              value.fetchMissingProductsGmHome(
                                  firstDate, endDate, routeNumber, 'Pending');
                              value.fetchMissingCountsGM(firstDate, endDate, routeNumber);
                            } else {
                              value.fetchMissingProductsRegion(firstDate, endDate,
                                  _selectedRegionId, routeNumber, 'Pending');
                              value.fetchMissingCountsRegion(
                                  firstDate, endDate, _selectedRegionId, routeNumber);
                            }
                          } else if (category == "Excess") {
                            value.setRouteCategoryForMissingOrExcessAdjust(category);
                            if (isAllRegions) {
                              value.fetchExcessProductsGmHome(
                                  firstDate, endDate, routeNumber);
                            } else {
                              value.fetchExcessProductsRegion(
                                  firstDate, endDate, _selectedRegionId, routeNumber);
                            }
                          }
                        },
                        onToggleIndexChanged: (index) {
                          value.setPageIndex;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () {
                        _showDateRangePickerDialog(
                          context,
                          value,
                          selectedCategory,
                          (DateTime start, DateTime end) {
                            setState(() {
                              _currentPageIndex = 0;
                            });
                            String routeNumber = value.selectedRouteForMiss.isNotEmpty
                                ? value.selectedRouteForMiss
                                : 'All';
                            final isAllRegions =
                                _selectedRegionId == 'All' || _selectedRegionId.isEmpty;
                            if (selectedCategory == "Missing") {
                              if (isAllRegions) {
                                value.fetchMissingCountsGM(start, end, routeNumber);
                                value.fetchMissingProductsGmHome(
                                  start,
                                  end,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              } else {
                                value.fetchMissingCountsRegion(
                                    start, end, _selectedRegionId, routeNumber);
                                value.fetchMissingProductsRegion(
                                  start,
                                  end,
                                  _selectedRegionId,
                                  routeNumber,
                                  value.selectedShortageSubTab,
                                );
                              }
                            } else {
                              if (isAllRegions) {
                                value.fetchExcessProductsGmHome(
                                  start,
                                  end,
                                  routeNumber,
                                );
                              } else {
                                value.fetchExcessProductsRegion(
                                  start,
                                  end,
                                  _selectedRegionId,
                                  routeNumber,
                                );
                              }
                            }
                          },
                        );
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: dateText,
                              fontSize: font13,
                              fontweight: wt400,
                              color: (fromDate.isNotEmpty && toDate.isNotEmpty)
                                  ? black0000
                                  : grey5454,
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: violet3F9D,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT15,
                Consumer<BranchManagerProvider>(
                  builder: (context32, salesManagerPro, child) {
                    final allRegionsList = [
                      {'name': 'All Regions', 'id': 'All'},
                      ..._allRegions,
                    ];

                    final isAllRegions =
                        _selectedRegionId == 'All' || _selectedRegionId.isEmpty;

                    final regionRoutes = salesManagerPro.salesManagerRoutes.where((route) {
                      if (route.routeName.trim().isEmpty ||
                          route.routeName.trim().toLowerCase() == 'all') {
                        return false;
                      }
                      if (!isAllRegions) {
                        if (!_routeMatchesSelectedRegion(route)) {
                          return false;
                        }
                      }
                      return true;
                    }).toList();

                    final List<String> uniqueRouteNames = [];
                    final Set<String> seenNames = {};
                    for (var r in regionRoutes) {
                      final name = r.routeName.trim();
                      if (name.isNotEmpty && !seenNames.contains(name)) {
                        seenNames.add(name);
                        uniqueRouteNames.add(name);
                      }
                    }

                    final currentSelected =
                        salesManagerPro.selectedRouteForMiss.trim();
                    final String dropdownRouteValue = (currentSelected.isNotEmpty &&
                            currentSelected.toLowerCase() != 'all' &&
                            uniqueRouteNames.contains(currentSelected))
                        ? currentSelected
                        : 'All';

                    bool isFiltered = (salesManagerPro.selectedRouteForMiss != "All" &&
                            salesManagerPro.selectedRouteForMiss.isNotEmpty) ||
                        salesManagerPro.missingFromDateTime != null ||
                        _selectedRegionId != "All" ||
                        _searchQuery.isNotEmpty;

                    return Row(
                      children: [
                        // 1. Region Dropdown
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: allRegionsList
                                        .any((r) => r['id'] == _selectedRegionId)
                                    ? _selectedRegionId
                                    : 'All',
                                isExpanded: true,
                                hint: Text(
                                  "Region",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                onChanged: (String? newRegionId) {
                                  if (newRegionId != null) {
                                    final selected = allRegionsList.firstWhere(
                                      (r) => r['id'] == newRegionId,
                                      orElse: () =>
                                          {'name': 'All Regions', 'id': 'All'},
                                    );
                                    _onRegionSelected(selected);
                                  }
                                },
                                items: allRegionsList.map((region) {
                                  return DropdownMenuItem<String>(
                                    value: region['id'],
                                    child: Text(
                                      region['name'] ?? '',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),

                        // 2. Route Dropdown
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: dropdownRouteValue,
                                isExpanded: true,
                                hint: Text(
                                  "Route",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                ),
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                onChanged: (String? newRoute) {
                                  if (newRoute == null) return;
                                  final isAll = newRoute == 'All' ||
                                      newRoute.toLowerCase() == 'all';
                                  final routeToSelect = isAll ? '' : newRoute;
                                  salesManagerPro.selectedRouteForMiss =
                                      isAll ? 'All' : newRoute;
                                  salesManagerPro.selectRouteNumber(routeToSelect);

                                  setState(() {
                                    _currentPageIndex = 0;
                                  });

                                  _fetchDataForCurrentSelection(
                                      route: isAll ? 'All' : newRoute);
                                },
                                items: [
                                  DropdownMenuItem<String>(
                                    value: 'All',
                                    child: Text(
                                      "All Routes",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  ...uniqueRouteNames.map((name) {
                                    return DropdownMenuItem<String>(
                                      value: name,
                                      child: Text(
                                        name,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),

                        // 4. Reset Button
                        if (isFiltered) ...[
                          const SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              _resetFilters(salesManagerPro);
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.replay,
                                size: 24,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                _getContentForSelectedCategoryForMissingOrExcessGM(
                  value.selectedRouteCategoryForMissingOrExcessAdjust,
                  context,
                  selectedRegionId: _selectedRegionId,
                  searchQuery: _searchQuery,
                  currentPageIndex: _currentPageIndex,
                  pageSize: _pageSize,
                  onPageSelected: (index, type) {
                    setState(() {
                      _currentPageIndex = index;
                    });
                  },
                  onPreviousPage: () {
                    if (_currentPageIndex > 0) {
                      setState(() {
                        _currentPageIndex--;
                      });
                    }
                  },
                  onNextPage: (type) {
                    setState(() {
                      _currentPageIndex++;
                    });
                  },
                  onSubTabChanged: () {
                    setState(() {
                      _currentPageIndex = 0;
                    });
                  },
                ),
              ],
            );
          }),
        ));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(String category,
    String routeId, BuildContext context, String regionId, String from) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context, routeId, regionId, from);
    case "Excess":
      return excessViewScreen(context, routeId, regionId, from);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcessGM(
  String category,
  BuildContext context, {
  String selectedRegionId = 'All',
  String searchQuery = '',
  int currentPageIndex = 0,
  int pageSize = 15,
  Function(int, String)? onPageSelected,
  VoidCallback? onPreviousPage,
  Function(String)? onNextPage,
  VoidCallback? onSubTabChanged,
}) {
  switch (category) {
    case "Missing":
      return missingViewScreenGM(
        context,
        selectedRegionId: selectedRegionId,
        searchQuery: searchQuery,
        currentPageIndex: currentPageIndex,
        pageSize: pageSize,
        onPageSelected: onPageSelected,
        onPreviousPage: onPreviousPage,
        onNextPage: onNextPage,
        onSubTabChanged: onSubTabChanged,
      );
    case "Excess":
      return excessViewScreenGM(
        context,
        selectedRegionId: selectedRegionId,
        searchQuery: searchQuery,
        currentPageIndex: currentPageIndex,
        pageSize: pageSize,
        onPageSelected: onPageSelected,
        onPreviousPage: onPreviousPage,
        onNextPage: onNextPage,
      );
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget missingViewScreen(
    BuildContext context, String routeId, String regionId, String from) {
  final value = Provider.of<BranchManagerProvider>(context, listen: false);
  final sales = Provider.of<BranchManagerProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Column(
      children: [
        const SizedBox(height: 10),
        if (selectedCategory == "Missing") ...[
          const SizedBox(height: 5),
          Consumer<BranchManagerProvider>(builder: (context59, sales, child) {
            return CustomToggleSwitchWithCountForNew(
              categories: const ['Pending', 'Approved', 'Reject'],
              counts: [
                sales.totalPendingCount,
                sales.totalApprovedCount,
                sales.totalRejectCount
              ],
              selectedCategory: value.selectedShortageSubTab,
              onCategorySelected: (subTab) {
                print("frome.............." + from);
                print("regionId............." + regionId);
                print("routeId............." + routeId);
                if (sales.isLoadingMissing) {
                  print("Still loading... ignoring duplicate click");
                  return;
                }
                value.setShortageSubTab(subTab);

                DateTime firstDate;
                DateTime endDate;
                if (sales.missingFromDateTime != null && sales.missingToDateTime != null) {
                  firstDate = sales.missingFromDateTime!;
                  endDate = sales.missingToDateTime!;
                } else {
                  DateTime day = DateTime.now();
                  firstDate = DateTime(day.year, day.month, day.day);
                  endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                }
                from == "route"
                    ? sales.fetchMissingCounts(
                        firstDate, endDate, routeId, "All")
                    : sales.fetchMissingCountsRegion(
                        firstDate, endDate, regionId, "All");

                String routeNumber = sales.selectedRouteForMiss.isNotEmpty
                    ? sales.selectedRouteForMiss
                    : 'All';
                from == "route"
                    ? sales.fetchMissingProducts(
                        firstDate, endDate, routeId, routeNumber, subTab)
                    : sales.fetchMissingProductsRegion(
                        firstDate, endDate, regionId, routeNumber, subTab);
              },
              onToggleIndexChanged: (index) {},
            );
          }),
          const SizedBox(height: 5),
        ],
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: Consumer<BranchManagerProvider>(
              builder: (context58, salesManagerPro, child) {
            if (salesManagerPro.isLoadingMissing) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
                  strokeWidth: 2.0,
                ),
              );
            }
            return salesManagerPro.missingProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context58, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.missingProductsList.length,
                    itemBuilder: (BuildContext context58, int index) {
                      var item = salesManagerPro.missingProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/images/routeimg.png",
                                        scale: 3.3,
                                        color: black0000,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        item.routeNumber,
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Consumer<BranchManagerProvider>(
                                    builder: (context1, value1, child) {
                                  return Text(
                                    "${item.productsList.fold(0.0, (innerSum, p) => innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0))} AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  );
                                })
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(outputDateFormat.format(item.addedDate),
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 13,
                                    )),
                                Text(item.approvalStatus == 'PENDING'? 'Added By: ${item.addedByName}':
                                item.approvalStatus == 'APPROVED'? 'Approved By: ${item.addedByName}':
                                'Rejected By: ${item.addedByName}',
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  bool hideIcons =
                                      item.approvalStatus == "APPROVED" ||
                                          item.approvalStatus == "REJECT";
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  );
          }),
        ),
      ],
    ),
  );
}

Widget missingViewScreenGM(
  BuildContext context, {
  String selectedRegionId = 'All',
  String searchQuery = '',
  int currentPageIndex = 0,
  int pageSize = 15,
  Function(int, String)? onPageSelected,
  VoidCallback? onPreviousPage,
  Function(String)? onNextPage,
  VoidCallback? onSubTabChanged,
}) {
  final value = Provider.of<BranchManagerProvider>(context, listen: false);
  final sales = Provider.of<BranchManagerProvider>(context, listen: false);
  String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;
  var height = MediaQuery.of(context).size.height;

  return Expanded(
    child: Column(
      children: [
        const SizedBox(height: 10),
        if (selectedCategory == "Missing") ...[
          const SizedBox(height: 5),
          Consumer<BranchManagerProvider>(builder: (context59, sales, child) {
            return CustomToggleSwitchWithCountForNew(
              categories: const ['Pending', 'Approved', 'Reject'],
              counts: [
                sales.totalPendingCount,
                sales.totalApprovedCount,
                sales.totalRejectCount
              ],
              selectedCategory: value.selectedShortageSubTab,
              onCategorySelected: (subTab) {
                if (sales.isLoadingMissing) {
                  return;
                }
                value.setShortageSubTab(subTab);
                if (onSubTabChanged != null) onSubTabChanged();

                DateTime firstDate;
                DateTime endDate;
                if (sales.missingFromDateTime != null &&
                    sales.missingToDateTime != null) {
                  firstDate = sales.missingFromDateTime!;
                  endDate = sales.missingToDateTime!;
                } else {
                  DateTime day = DateTime.now();
                  firstDate = DateTime(day.year, day.month, day.day);
                  endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));
                }

                String routeNumber = sales.selectedRouteForMiss.isNotEmpty
                    ? sales.selectedRouteForMiss
                    : 'All';

                final isAllRegions =
                    selectedRegionId == 'All' || selectedRegionId.isEmpty;
                if (isAllRegions) {
                  sales.fetchMissingCountsGM(firstDate, endDate, routeNumber);
                  sales.fetchMissingProductsGmHome(
                      firstDate, endDate, routeNumber, subTab);
                } else {
                  sales.fetchMissingCountsRegion(
                      firstDate, endDate, selectedRegionId, routeNumber);
                  sales.fetchMissingProductsRegion(
                      firstDate, endDate, selectedRegionId, routeNumber, subTab);
                }
              },
              onToggleIndexChanged: (index) {},
            );
          }),
          const SizedBox(height: 5),
        ],
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: Consumer<BranchManagerProvider>(
              builder: (context58, salesManagerPro, child) {
            if (salesManagerPro.isLoadingMissing) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
                  strokeWidth: 2.0,
                ),
              );
            }

            final filteredList =
                salesManagerPro.missingProductsList.where((item) {
              if (searchQuery.isEmpty) return true;
              final q = searchQuery.toLowerCase();
              final routeMatch = item.routeNumber.toLowerCase().contains(q);
              final addedByMatch = item.addedByName.toLowerCase().contains(q);
              final statusMatch = item.approvalStatus.toLowerCase().contains(q);
              final productMatch = item.productsList
                  .any((p) => p.productName.toLowerCase().contains(q));
              return routeMatch || addedByMatch || statusMatch || productMatch;
            }).toList();

            if (filteredList.isEmpty) {
              return Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(
                  text: "No Data found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              );
            }

            final totalCount = filteredList.length;
            final startIndex = currentPageIndex * pageSize;
            final pageItems = (startIndex < totalCount)
                ? filteredList.skip(startIndex).take(pageSize).toList()
                : <MissingAndExcessModel>[];

            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (BuildContext context58, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: pageItems.length,
                    itemBuilder: (BuildContext context58, int index) {
                      var item = pageItems[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/images/routeimg.png",
                                        scale: 3.3,
                                        color: black0000,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        item.routeNumber,
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Consumer<BranchManagerProvider>(
                                    builder: (context1, value1, child) {
                                  return Text(
                                    "${item.productsList.fold(0.0, (innerSum, p) => innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0))} AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    ),
                                  );
                                })
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(outputDateFormat.format(item.addedDate),
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 13,
                                    )),
                                Text(
                                    item.approvalStatus == 'PENDING'
                                        ? 'Added By: ${item.addedByName}'
                                        : item.approvalStatus == 'APPROVED'
                                            ? 'Approved By: ${item.addedByName}'
                                            : 'Rejected By: ${item.addedByName}',
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                if (totalCount > pageSize &&
                    onPageSelected != null &&
                    onPreviousPage != null &&
                    onNextPage != null) ...[
                  const SizedBox(height: 10),
                  FirestorePaginationWidget(
                    totalDocCount: totalCount,
                    pageSize: pageSize,
                    currentPageIndex: currentPageIndex,
                    isLoading: salesManagerPro.isLoadingMissing,
                    callType: 'GM_MISSING',
                    onPageSelected: onPageSelected,
                    onPreviousPage: onPreviousPage,
                    onNextPage: onNextPage,
                  ),
                  const SizedBox(height: 6),
                ],
              ],
            );
          }),
        ),
      ],
    ),
  );
}

Widget excessViewScreen(
    BuildContext context, String routeId, String regionId, String from) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Expanded(
    child: Consumer<BranchManagerProvider>(
        builder: (context88, salesManagerPro, child) {
      return Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: salesManagerPro.excessProductsList.isNotEmpty
                ? ListView.separated(
                    separatorBuilder: (BuildContext context54, int index) {
                      return const SizedBox(
                        height: 16,
                      );
                    },
                    itemCount: salesManagerPro.excessProductsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      print("length..........." +
                          salesManagerPro.excessProductsList.length.toString());
                      var item = salesManagerPro.excessProductsList[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 3.3,
                                  color: black0000,
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  item.routeNumber,
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(outputDateFormat.format(item.addedDate),
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            Divider(
                              height: 0.04,
                              color: grey9B9B.withOpacity(0.4),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.productsList.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context58, int index2) {
                                  ProductsForSalesManagerModel item2 =
                                      item.productsList[index2];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 7.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(item2.productName,
                                            style: GoogleFonts.poppins(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            )),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 10),
                                          child: Text(item2.quantity.toString(),
                                              style: GoogleFonts.poppins(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              )),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          ],
                        ),
                      );
                    })
                : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ),
          ),
        ],
      );
    }),
  );
}

Widget excessViewScreenGM(
  BuildContext context, {
  String selectedRegionId = 'All',
  String searchQuery = '',
  int currentPageIndex = 0,
  int pageSize = 15,
  Function(int, String)? onPageSelected,
  VoidCallback? onPreviousPage,
  Function(String)? onNextPage,
}) {
  var height = MediaQuery.of(context).size.height;

  return Expanded(
    child: Consumer<BranchManagerProvider>(
        builder: (context88, salesManagerPro, child) {
      if (salesManagerPro.isLoadingExcess) {
        return const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF008ED0)),
            strokeWidth: 2.0,
          ),
        );
      }

      final filteredList = salesManagerPro.excessProductsList.where((item) {
        if (searchQuery.isEmpty) return true;
        final q = searchQuery.toLowerCase();
        final routeMatch = item.routeNumber.toLowerCase().contains(q);
        final addedByMatch = item.addedByName.toLowerCase().contains(q);
        final productMatch = item.productsList
            .any((p) => p.productName.toLowerCase().contains(q));
        return routeMatch || addedByMatch || productMatch;
      }).toList();

      if (filteredList.isEmpty) {
        return Container(
          height: height / 2,
          alignment: Alignment.center,
          child: Text_Widget(
            text: "No Data found",
            fontSize: font14,
            fontweight: wt500,
            color: Colors.black,
          ),
        );
      }

      final totalCount = filteredList.length;
      final startIndex = currentPageIndex * pageSize;
      final pageItems = (startIndex < totalCount)
          ? filteredList.skip(startIndex).take(pageSize).toList()
          : <MissingAndExcessModel>[];

      return Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (BuildContext context54, int index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: pageItems.length,
              itemBuilder: (BuildContext context, int index) {
                var item = pageItems[index];
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 13),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/images/routeimg.png",
                                scale: 3.3,
                                color: black0000,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                item.routeNumber,
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              )
                            ],
                          ),
                          if (item.addedByName.isNotEmpty)
                            Text(
                              "Added By : ${item.addedByName}",
                              style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(outputDateFormat.format(item.addedDate),
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                          )),
                      const SizedBox(
                        height: 8,
                      ),
                      Divider(
                        height: 0.04,
                        color: grey9B9B.withOpacity(0.4),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: item.productsList.length,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder:
                              (BuildContext context58, int index2) {
                            ProductsForSalesManagerModel item2 =
                                item.productsList[index2];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 7.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(item2.productName,
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      )),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(right: 10),
                                    child: Text(item2.quantity.toString(),
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        )),
                                  )
                                ],
                              ),
                            );
                          }),
                    ],
                  ),
                );
              },
            ),
          ),
          if (totalCount > pageSize)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: FirestorePaginationWidget(
                totalDocCount: totalCount,
                pageSize: pageSize,
                currentPageIndex: currentPageIndex,
                isLoading: false,
                callType: 'excess_gm',
                onPageSelected: (index, type) {
                  onPageSelected?.call(index, type);
                },
                onPreviousPage: () {
                  onPreviousPage?.call();
                },
                onNextPage: (type) {
                  onNextPage?.call(type);
                },
              ),
            ),
        ],
      );
    }),
  );
}

class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget(
      {super.key,
      required this.items,
      this.fontSize,
      this.label,
      this.title,
      this.textColor,
      this.fontWeight,
      this.initialValue,
      this.onChanged,
      this.titleAlignment,
      this.itemStyle,
      this.showPrefixIcon = false,
      this.width,
      this.borderColor,
      this.borderRadius,
      this.height});

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}

Future<void> _showDateRangePickerDialog(
  BuildContext context,
  BranchManagerProvider salesManagerPro,
  String type, // "Missing" or "Excess"
  void Function(DateTime start, DateTime end) onSelected,
) async {
  PickerDateRange? pickedRange;
  
  // Resolve initial selected range based on type
  DateTime? currentStart = type == "Missing" 
      ? salesManagerPro.missingFromDateTime 
      : salesManagerPro.excessFromDateTime;
  DateTime? currentEnd = type == "Missing" 
      ? salesManagerPro.missingToDateTime 
      : salesManagerPro.excessToDateTime;

  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Select Date Range"),
            content: SizedBox(
              width: 300,
              height: 350,
              child: SfDateRangePicker(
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
                initialSelectedRange: currentStart != null && currentEnd != null
                    ? PickerDateRange(currentStart, currentEnd)
                    : null,
                minDate: DateTime(2020),
                maxDate: DateTime.now(),
                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                  setState(() {
                    pickedRange = args.value;
                  });
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3F9D,
                ),
                onPressed: (pickedRange != null &&
                        pickedRange!.startDate != null &&
                        pickedRange!.endDate != null)
                    ? () {
                        DateTime start = DateTime(
                          pickedRange!.startDate!.year,
                          pickedRange!.startDate!.month,
                          pickedRange!.startDate!.day,
                          0, 0, 0,
                        );
                        DateTime end = DateTime(
                          pickedRange!.endDate!.year,
                          pickedRange!.endDate!.month,
                          pickedRange!.endDate!.day,
                          23, 59, 59, 999,
                        );
                        
                        if (type == "Missing") {
                          salesManagerPro.setMissingDateRange(start, end);
                        } else {
                          salesManagerPro.setExcessDateRange(start, end);
                        }
                        
                        onSelected(start, end);
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
