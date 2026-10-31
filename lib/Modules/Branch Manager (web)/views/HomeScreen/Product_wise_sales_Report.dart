import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:provider/provider.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../Branch Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

class ProductWiseSalesReport extends StatefulWidget {
  final String? regionId;
  final String? regionName;
  final String? from;
  final String? routeId;
  final String? routeNumber;

  const ProductWiseSalesReport({
    super.key,
    this.regionId,
    this.regionName,
    this.from,
    this.routeId,
    this.routeNumber,
  });

  @override
  State<ProductWiseSalesReport> createState() => _ProductWiseSalesReportState();
}

class _ProductWiseSalesReportState extends State<ProductWiseSalesReport> {
  List<Map<String, String>> _assignedRegions = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.regionId ?? '';
    _selectedRegionName = widget.regionName ?? '';
    _loadAssignedRegions();
  }

  @override
  void didUpdateWidget(covariant ProductWiseSalesReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newId = widget.regionId ?? '';
    final oldId = oldWidget.regionId ?? '';
    final newName = widget.regionName ?? '';
    final oldName = oldWidget.regionName ?? '';
    if ((newId.isNotEmpty && newId != oldId) ||
        (newName.isNotEmpty && newName != oldName)) {
      setState(() {
        _selectedRegionId = newId;
        _selectedRegionName = newName;
      });
      _fetchProductSalesReport();
    }
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ?? prefs.getString('regionId') ?? '';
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
        print("Error fetching regions in homeScreen: $e");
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

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (_selectedRegionName.isEmpty && regions.isNotEmpty) {
          _selectedRegionName = regions.first['name'] ?? '';
          _selectedRegionId = regions.first['id'] ?? '';
        }
      });

      if (_selectedRegionId.isNotEmpty) {
        final smMainPro =
            Provider.of<SalesManagerMainProvider>(context, listen: false);
        smMainPro.clearProductWiseSalesReportFilters();
        smMainPro.getSalesManagerRoutesAndExecutives(_selectedRegionId);
        _fetchProductSalesReport();
      }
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

    final smMainPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    // Clear previous route / executive selection when changing region
    smMainPro.clearProductWiseSalesReportFilters();

    // Dynamically update Route and Executive lists based on the selected region
    smMainPro.getSalesManagerRoutesAndExecutives(_selectedRegionId);

    // Fetch and display product-wise report for the selected region
    _fetchProductSalesReport();
  }

  void _fetchProductSalesReport() {
    final smMainPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    if (_selectedRegionId.isEmpty) return;

    DateTime startDate;
    DateTime endDate;
    if (smMainPro.salesReportFromDateTime != null &&
        smMainPro.salesReportToDateTime != null) {
      startDate = smMainPro.salesReportFromDateTime!;
      endDate = smMainPro.salesReportToDateTime!;
    } else {
      DateTime day = DateTime.now();
      startDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      smMainPro.setSalesReportFromDate(startDate);
      smMainPro.setSalesReportToDate(endDate);
    }

    final selectedRouteName =
        smMainPro.selectedNewEnquiryRouteForProductWiseSalesReport;
    if (widget.from == "route") {
      smMainPro.fetchProductSalesReportForSmAllData(
        regionId: _selectedRegionId,
        startDate: startDate,
        endDate: endDate,
        regionName: _selectedRegionName,
        routeNumber: widget.routeNumber ?? '',
      );
    } else if (selectedRouteName.isNotEmpty && selectedRouteName != "All") {
      smMainPro.fetchProductSalesReportForSmAllData(
        regionId: _selectedRegionId,
        startDate: startDate,
        endDate: endDate,
        regionName: _selectedRegionName,
        routeNumber: selectedRouteName,
      );
    } else {
      smMainPro.fetchProductSalesReportForSmAllData(
        regionId: _selectedRegionId,
        startDate: startDate,
        endDate: endDate,
        regionName: _selectedRegionName,
      );
    }
  }

  Widget _buildRegionDropdown(bool isWeb) {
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
      height: isWeb ? 50 : 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentValue,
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
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(14),
          items: dropdownRegions.map((region) {
            return DropdownMenuItem<String>(
              value: region['id'],
              child: Text(
                region['name'] ?? '',
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                ),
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;
    return Consumer<DashboardScreenProviderForBM>(
        builder: (context, valuePr, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Product wise sales Report ",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            widget.from == "admin" ? back(context) : valuePr.backProduct();
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Consumer<SalesManagerMainProvider>(
                    builder: (context44, smMainPro, child) {
                      return InkWell(
                        onTap: () => _showProductSalesDateRangePickerDialog(
                          context: context,
                          smMainPro: smMainPro,
                          onRangeSelected: (firstDate, endDate) {
                            if (widget.from == "route") {
                              smMainPro.fetchProductSalesReportForSmAllData(
                                regionId: _selectedRegionId,
                                startDate: firstDate,
                                endDate: endDate,
                                regionName: _selectedRegionName,
                                routeNumber: widget.routeNumber ?? '',
                              );
                            } else {
                              final selectedRouteName = smMainPro
                                  .selectedNewEnquiryRouteForProductWiseSalesReport;
                              if (selectedRouteName.isNotEmpty &&
                                  selectedRouteName != "All") {
                                smMainPro.fetchProductSalesReportForSmAllData(
                                  regionId: _selectedRegionId,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  regionName: _selectedRegionName,
                                  routeNumber: selectedRouteName,
                                );
                              } else {
                                smMainPro.fetchProductSalesReportForSmAllData(
                                  regionId: _selectedRegionId,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  regionName: _selectedRegionName,
                                );
                              }
                            }
                          },
                        ),
                        child: Container(
                          height: height / 17.5,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month_outlined,
                                    color: violet3F9D,
                                  ),
                                  const SizedBox(width: 8),
                                  Text_Widget(
                                    text: (smMainPro.salesReportFromDate.isNotEmpty &&
                                            smMainPro.salesReportToDate.isNotEmpty)
                                        ? "${smMainPro.salesReportFromDate} - ${smMainPro.salesReportToDate}"
                                        : "Select Date Range",
                                    fontSize: font13,
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (widget.from != "route") ...[
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 1,
                          child: _buildRegionDropdown(isWeb),
                        ),
                        const SizedBox(width: 8),
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> routeList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "route" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                width: width,
                                height: isWeb ? 50 : 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'route_${_selectedRegionId}|${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return routeList;
                                    }

                                    return routeList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryRouteForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByRouteForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Route",
                                        hintStyle: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByRouteForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      color: Colors.white,
                                      elevation: 4,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        color: Colors.white,
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title: Text(
                                                suggestion.displayName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByRouteForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> executiveList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "executive" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                height: isWeb ? 50 : 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'executive_${_selectedRegionId}|${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return executiveList;
                                    }

                                    return executiveList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryFilterNameForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryFilterNameForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Sales Executive",
                                        hintStyle: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      color: Colors.white,
                                      elevation: 4,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        color: Colors.white,
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title: Text(
                                                suggestion.displayName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(
                  height: 24,
                ),
                Consumer<SalesManagerMainProvider>(
                    builder: (context57, salesReportPro, child) {
                  return !salesReportPro.productReportIsLoadingForSm
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizedBoxHT10,
                            salesReportPro.fiveGallonBottleCountForSm > 0
                                ? Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text_Widget(
                                      text: 'Five Gallon Bottle',
                                      fontSize: font13,
                                      fontweight: wt600,
                                      color: black1111,
                                    ))
                                : SizedBox.shrink(),
                            sizedBoxHT10,
                            Consumer<SalesManagerMainProvider>(
                                builder: (context23, salesReportPro, child) {
                              return ProductStatusCard(
                                text: "5 Gallon Bottle",
                                productImage: 'assets/bottle_Img.png',
                                count: salesReportPro.fiveGallonBottleCountForSm
                                    .toInt(),
                                total: salesReportPro.totalPriceAmount,
                                // salesReportPro.fiveGallonBottleCountForSm*salesReportPro.fiveGallonPriceForSm,
                              );
                            }),
                            salesReportPro
                                    .productReportPetBottlesForSm.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Pet Bottles",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : SizedBox.shrink(),
                            sizedBoxHT5,
                            salesReportPro
                                    .productReportPetBottlesForSm.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportPetBottlesForSm.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context56, index) {
                                        var items = salesReportPro
                                                .productReportPetBottlesForSm[
                                            index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                            text: items.productName,
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            total: items.productTotal,
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                            salesReportPro
                                    .productReportAccessoriesForSm.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Accessories",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro
                                    .productReportAccessoriesForSm.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportAccessoriesForSm.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items = salesReportPro
                                                .productReportAccessoriesForSm[
                                            index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro.others.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Others",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            salesReportPro.others.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro.others.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items =
                                            salesReportPro.others[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro.productReportCoupons.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Coupons",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            salesReportPro.productReportCoupons.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportCoupons.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items = salesReportPro
                                            .productReportCoupons[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                          ],
                        )
                      : Center(child: CircularProgressIndicator());
                }),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ProductWiseSalesReportGM extends StatelessWidget {
  final String regionId;
  final String regionName;
  final String from;
  final String routeId;
  final String routeNumber;
  const ProductWiseSalesReportGM({
    super.key,
    required this.regionId,
    required this.regionName,
    required this.from,
    required this.routeId,
    required this.routeNumber,
  });

  @override
  Widget build(BuildContext context) {
    return ProductWiseSalesReport(
      regionId: regionId,
      regionName: regionName,
      from: from,
      routeId: routeId,
      routeNumber: routeNumber,
    );
  }
}

class ProductWiseSalesReportGMHome extends StatefulWidget {
  const ProductWiseSalesReportGMHome({super.key});

  @override
  State<ProductWiseSalesReportGMHome> createState() =>
      _ProductWiseSalesReportGMHomeState();
}

class _ProductWiseSalesReportGMHomeState
    extends State<ProductWiseSalesReportGMHome> {
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final smMainProInstance =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      final validRegions = smMainProInstance.regions
          .where((r) =>
              r["id"]?.toString().toLowerCase() != "all" &&
              r["name"]?.toString().toLowerCase() != "all")
          .toList();

      if (validRegions.isEmpty) {
        await smMainProInstance.fetchRegionsForGM();
      }
      _initializeDefaultRegion();
    });
  }

  void _initializeDefaultRegion() {
    if (!mounted) return;
    final smMainPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    final Set<String> seenIds = {};
    final regionsList = smMainPro.regions
        .where((r) {
          final id = r["id"]?.toString() ?? "";
          final name = r["name"]?.toString() ?? "";
          return id.toLowerCase() != "all" &&
              name.toLowerCase() != "all" &&
              id.isNotEmpty &&
              seenIds.add(id);
        })
        .toList();

    if (regionsList.isNotEmpty) {
      final defaultRegion = (_selectedRegionId.isNotEmpty &&
              regionsList.any((r) => r["id"] == _selectedRegionId))
          ? regionsList.firstWhere((r) => r["id"] == _selectedRegionId)
          : regionsList.first;

      setState(() {
        _selectedRegionId = defaultRegion["id"]?.toString() ?? '';
        _selectedRegionName = defaultRegion["name"]?.toString() ?? '';
      });
      smMainPro.clearProductWiseSalesReportFilters();
      smMainPro.getSalesManagerRoutesAndExecutives(_selectedRegionId);
      _fetchProductSalesReport();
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

    final smMainPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    // Clear previous route / executive selection when changing region
    smMainPro.clearProductWiseSalesReportFilters();

    // Dynamically update Route and Executive lists based on the selected region
    smMainPro.getSalesManagerRoutesAndExecutives(_selectedRegionId);

    // Fetch and display product-wise report for the selected region
    _fetchProductSalesReport();
  }

  void _fetchProductSalesReport({DateTime? startDate, DateTime? endDate}) {
    final smMainPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    if (_selectedRegionId.isEmpty) return;

    DateTime start;
    DateTime end;
    if (startDate != null && endDate != null) {
      start = startDate;
      end = endDate;
    } else if (smMainPro.salesReportFromDateTime != null &&
        smMainPro.salesReportToDateTime != null) {
      start = smMainPro.salesReportFromDateTime!;
      end = smMainPro.salesReportToDateTime!;
    } else {
      DateTime day = DateTime.now();
      start = DateTime(day.year, day.month, day.day, 0, 0, 0);
      end = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      smMainPro.setSalesReportFromDate(start);
      smMainPro.setSalesReportToDate(end);
    }

    final selectedRouteName =
        smMainPro.selectedNewEnquiryRouteForProductWiseSalesReport;
    if (selectedRouteName.isNotEmpty && selectedRouteName != "All") {
      smMainPro.fetchProductSalesReportForSmAllData(
        regionId: _selectedRegionId,
        startDate: start,
        endDate: end,
        regionName: _selectedRegionName,
        routeNumber: selectedRouteName,
      );
    } else {
      smMainPro.fetchProductSalesReportForSmAllData(
        regionId: _selectedRegionId,
        startDate: start,
        endDate: end,
        regionName: _selectedRegionName,
      );
    }
  }

  Widget _buildRegionDropdown(
      bool isWeb, List<Map<String, String>> dropdownRegions) {
    final List<Map<String, String>> uniqueRegions = [];
    final Set<String> seenIds = {};

    for (final r in dropdownRegions) {
      final id = r['id']?.toString() ?? '';
      final name = r['name']?.toString() ?? '';
      if (id.isNotEmpty && seenIds.add(id)) {
        uniqueRegions.add({'id': id, 'name': name.isNotEmpty ? name : id});
      }
    }

    if (_selectedRegionId.isNotEmpty && seenIds.add(_selectedRegionId)) {
      uniqueRegions.add({
        'id': _selectedRegionId,
        'name': _selectedRegionName.isNotEmpty
            ? _selectedRegionName
            : _selectedRegionId,
      });
    }

    final bool hasSelected =
        uniqueRegions.any((r) => r['id'] == _selectedRegionId);
    final String? currentValue =
        hasSelected && _selectedRegionId.isNotEmpty ? _selectedRegionId : null;

    return Container(
      height: isWeb ? 50 : 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: currentValue,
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
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(14),
          items: uniqueRegions.map((region) {
            return DropdownMenuItem<String>(
              value: region['id'],
              child: Text(
                region['name'] ?? '',
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newRegionId) {
            if (newRegionId != null) {
              final selected = uniqueRegions.firstWhere(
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;

    return Consumer<DashboardScreenProviderForGM>(
      builder: (context, gmDashboard, child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: "Product wise sales Report ",
            fontSize: 16,
            fontWeight: wt500,
            onBackPressed: () {
              if (gmDashboard.showProductWiseSalesReport == true) {
                gmDashboard.backProductWiseSalesReport();
                return;
              }
              if (Navigator.of(context).canPop()) {
                back(context);
              }
            },
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Consumer<SalesManagerMainProvider>(
                      builder: (context44, smMainPro, child) {
                        return InkWell(
                          onTap: () => _showProductSalesDateRangePickerDialog(
                            context: context,
                            smMainPro: smMainPro,
                            onRangeSelected: (firstDate, endDate) {
                              final selectedRouteName = smMainPro
                                  .selectedNewEnquiryRouteForProductWiseSalesReport;
                              if (selectedRouteName.isNotEmpty &&
                                  selectedRouteName != "All") {
                                smMainPro.fetchProductSalesReportForSmAllData(
                                  regionId: _selectedRegionId,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  regionName: _selectedRegionName,
                                  routeNumber: selectedRouteName,
                                );
                              } else {
                                smMainPro.fetchProductSalesReportForSmAllData(
                                  regionId: _selectedRegionId,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  regionName: _selectedRegionName,
                                );
                              }
                            },
                          ),
                          child: Container(
                            height: height / 17.5,
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_month_outlined,
                                      color: violet3F9D,
                                    ),
                                    const SizedBox(width: 8),
                                    Text_Widget(
                                      text: (smMainPro.salesReportFromDate
                                                  .isNotEmpty &&
                                              smMainPro.salesReportToDate
                                                  .isNotEmpty)
                                          ? "${smMainPro.salesReportFromDate} - ${smMainPro.salesReportToDate}"
                                          : "Select Date Range",
                                      fontSize: font13,
                                    ),
                                  ],
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Consumer<SalesManagerMainProvider>(
                          builder: (context, bmSalesProvider, child) {
                            final Set<String> seenIds = {};
                            final regionsList = bmSalesProvider.regions
                                .where((region) {
                                  final id = region["id"]?.toString() ?? '';
                                  final name = region["name"]?.toString() ?? '';
                                  return id.toLowerCase() != "all" &&
                                      name.toLowerCase() != "all" &&
                                      id.isNotEmpty &&
                                      seenIds.add(id);
                                })
                                .map((e) => {
                                      "name": e["name"]?.toString() ?? '',
                                      "id": e["id"]?.toString() ?? '',
                                    })
                                .toList();

                            if (regionsList.isNotEmpty &&
                                (_selectedRegionId.isEmpty ||
                                    !regionsList.any((r) => r["id"] == _selectedRegionId))) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (mounted && _selectedRegionId != regionsList.first["id"]!) {
                                  setState(() {
                                    _selectedRegionId = regionsList.first["id"]!;
                                    _selectedRegionName = regionsList.first["name"]!;
                                  });
                                  bmSalesProvider.clearProductWiseSalesReportFilters();
                                  bmSalesProvider.getSalesManagerRoutesAndExecutives(_selectedRegionId);
                                  _fetchProductSalesReport();
                                }
                              });
                            }

                            return Expanded(
                              flex: 1,
                              child: _buildRegionDropdown(isWeb, regionsList),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> routeList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "route" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                width: width,
                                height: isWeb ? 50 : 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'route_${_selectedRegionId}|${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return routeList;
                                    }

                                    return routeList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryRouteForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByRouteForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Route",
                                        hintStyle: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByRouteForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      color: Colors.white,
                                      elevation: 4,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        color: Colors.white,
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title: Text(
                                                suggestion.displayName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByRouteForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> executiveList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "executive" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                height: isWeb ? 50 : 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'executive_${_selectedRegionId}|${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return executiveList;
                                    }

                                    return executiveList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryFilterNameForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryFilterNameForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Sales Executive",
                                        hintStyle: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      color: Colors.white,
                                      elevation: 4,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        color: Colors.white,
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title: Text(
                                                suggestion.displayName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Consumer<SalesManagerMainProvider>(
                      builder: (context57, salesReportPro, child) {
                    return !salesReportPro.productReportIsLoadingForSm
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              salesReportPro.fiveGallonBottleCountForSm > 0
                                  ? Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: 'Five Gallon Bottle',
                                        fontSize: font13,
                                        fontweight: wt600,
                                        color: black1111,
                                      ))
                                  : const SizedBox.shrink(),
                              sizedBoxHT10,
                              Consumer<SalesManagerMainProvider>(
                                  builder: (context23, salesReportPro, child) {
                                return ProductStatusCard(
                                  text: "5 Gallon Bottle",
                                  productImage: 'assets/bottle_Img.png',
                                  count: salesReportPro
                                      .fiveGallonBottleCountForSm
                                      .toInt(),
                                  total: salesReportPro.totalPriceAmount,
                                );
                              }),
                              salesReportPro
                                      .productReportPetBottlesForSm.isNotEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10.0, top: 10),
                                      child: Text(
                                        "Pet Bottles",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              sizedBoxHT5,
                              salesReportPro
                                      .productReportPetBottlesForSm.isNotEmpty
                                  ? Consumer<SalesManagerMainProvider>(builder:
                                      (context23, salesReportPro, child) {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: salesReportPro
                                            .productReportPetBottlesForSm
                                            .length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context56, index) {
                                          var items = salesReportPro
                                                  .productReportPetBottlesForSm[
                                              index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5.0),
                                            child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal,
                                            ),
                                          );
                                        },
                                      );
                                    })
                                  : const SizedBox.shrink(),
                              salesReportPro
                                      .productReportAccessoriesForSm.isNotEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10.0, top: 10),
                                      child: Text(
                                        "Accessories",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              const SizedBox(height: 5),
                              salesReportPro
                                      .productReportAccessoriesForSm.isNotEmpty
                                  ? Consumer<SalesManagerMainProvider>(builder:
                                      (context23, salesReportPro, child) {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: salesReportPro
                                            .productReportAccessoriesForSm
                                            .length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context81, index) {
                                          var items = salesReportPro
                                                  .productReportAccessoriesForSm[
                                              index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5.0),
                                            child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal,
                                            ),
                                          );
                                        },
                                      );
                                    })
                                  : const SizedBox.shrink(),
                              const SizedBox(height: 5),
                              salesReportPro.others.isNotEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10.0, top: 10),
                                      child: Text(
                                        "Others",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              salesReportPro.others.isNotEmpty
                                  ? Consumer<SalesManagerMainProvider>(builder:
                                      (context23, salesReportPro, child) {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        itemCount:
                                            salesReportPro.others.length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context81, index) {
                                          var items =
                                              salesReportPro.others[index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5.0),
                                            child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal,
                                            ),
                                          );
                                        },
                                      );
                                    })
                                  : const SizedBox.shrink(),
                              const SizedBox(height: 5),
                              salesReportPro
                                      .productReportCoupons.isNotEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10.0, top: 10),
                                      child: Text(
                                        "Coupons",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              salesReportPro
                                      .productReportCoupons.isNotEmpty
                                  ? Consumer<SalesManagerMainProvider>(builder:
                                      (context23, salesReportPro, child) {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: salesReportPro
                                            .productReportCoupons.length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context81, index) {
                                          var items = salesReportPro
                                              .productReportCoupons[index];
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5.0),
                                            child: ProductStatusCard(
                                              text: items.productName,
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal,
                                            ),
                                          );
                                        },
                                      );
                                    })
                                  : const SizedBox.shrink(),
                            ],
                          )
                        : const Center(child: CircularProgressIndicator());
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProductStatusCard extends StatelessWidget {
  const ProductStatusCard({
    super.key,
    required this.text,
    required this.productImage,
    required this.count,
    required this.total,
  });
  final String text;
  final String productImage;
  final int count;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  height: 37,
                  width: 37,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: text == "5 Gallon Bottle"
                        ? Image.asset(productImage)
                        : Image.network(productImage),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text_Widget(
                    text: text,
                    color: black0000,
                    fontSize: 13,
                    fontweight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text_Widget(
                text: count.toString(),
                color: black0000,
                fontSize: 13,
                fontweight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text_Widget(
                text: '${amountFormat(total)}AED',
                color: black0000,
                fontSize: 13,
                fontweight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            width: 4,
          )
        ],
      ),
    );
  }
}

class ProductStatusCardGmHome extends StatelessWidget {
  const ProductStatusCardGmHome({
    super.key,
    required this.text,
    required this.productImage,
    required this.count,
    this.total = 0,
  });
  final String text;
  final String productImage;
  final int count;
  final double total;

  @override
  Widget build(BuildContext context) {
    return ProductStatusCard(
      text: text,
      productImage: productImage,
      count: count,
      total: total,
    );
  }
}

Future<void> _showProductSalesDateRangePickerDialog({
  required BuildContext context,
  required SalesManagerMainProvider smMainPro,
  required void Function(DateTime start, DateTime end) onRangeSelected,
}) async {
  PickerDateRange? pickedRange;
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
                initialSelectedRange: smMainPro.salesReportFromDateTime != null &&
                        smMainPro.salesReportToDateTime != null
                    ? PickerDateRange(
                        smMainPro.salesReportFromDateTime!,
                        smMainPro.salesReportToDateTime!,
                      )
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
                onPressed: (pickedRange != null && pickedRange!.startDate != null)
                    ? () {
                        DateTime start = pickedRange!.startDate!;
                        DateTime end = pickedRange!.endDate ?? start;

                        smMainPro.setSalesReportFromDate(start);
                        smMainPro.setSalesReportToDate(end);

                        DateTime firstDate = DateTime(start.year, start.month, start.day, 0, 0, 0);
                        DateTime endDate = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

                        onRangeSelected(firstDate, endDate);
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
