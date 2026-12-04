import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/bulk_change/widgets.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/bulk_customer_change_model.dart';
import '../providers/bulk_customer_change_provider.dart';
import '../services/bulk_customer_change_service.dart';
import '../widgets/bulk_change_new_widgets.dart';

class ChangeNewScreen extends StatefulWidget {
  const ChangeNewScreen({super.key});

  @override
  State<ChangeNewScreen> createState() => _ChangeNewScreenState();
}

class _ChangeNewScreenState extends State<ChangeNewScreen> {
  BulkChangeProgressModel _progressState = BulkChangeProgressModel();
  final BulkCustomerChangeService _bulkService = BulkCustomerChangeService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      provider.clearAllChangeScreenFilters();
      provider.removeBulkCustomerAllIndex();
      provider.totalPossibleDocCount = 0;
      provider.isEnableBulkCustomerSelection = false;
      provider.bulkSerachController.clear();
      provider.customersReportList.clear();
      provider.filterCustomersReportList.clear();
      provider.customersCurrentPageIndex = 0;
      provider.customersTotalPages = 0;
      provider.customersDocCount = 0;
    });
  }

  bool _listEq(List<String> a, List<String> b) => listEquals(a, b);

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AdminProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context),
                        sizedBoxHT16,
                        _buildFromContainer(provider),
                        sizedBoxHT20,
                        _buildToContainer(provider),
                        sizedBoxHT20,
                        _buildDataTableContainer(provider),
                        sizedBoxHT30,
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Center(child: PaginationCustomerWidget()),
                ),
              ],
            ),
          ),

          // Progress Overlay Modal for real-time updates
          BulkChangeProgressOverlay(
            progress: _progressState,
            onDismiss: () {
              setState(() {
                _progressState = _progressState.copyWith(
                  isUpdating: false,
                  errorMessage: null,
                  successMessage: null,
                );
              });
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 1. SCREEN HEADER
  // ============================================================
  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => back(context),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Icon(Icons.arrow_back, size: 20, color: black1111),
          ),
        ),
        sizedBoxWT12,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bulk Customer Change",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: black1111,
              ),
            ),
            Text(
              "Filter customers and batch update their routes, pricing, and service schedules",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: grey5454,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // 2. FROM SECTION (CONTAINER)
  // ============================================================
  Widget _buildFromContainer(AdminProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FROM Header with Title on Left and Clear All on Right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "FROM",
                      style: GoogleFonts.poppins(
                  
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  Text(
                    "Filter Criteria",
                    style: GoogleFonts.poppins(
                      color: black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              _clearAllButton(provider),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 12,
            runSpacing: 12,
            children: [
              _regionFromField(provider),
              _routeFromField(provider),
              _locationFromField(provider),
              _sectionFromField(provider),
              _salesExecutiveFromField(provider),
              _buildingFromField(provider),
              _buildingNumberFromField(provider),
              _serviceDayFromField(provider),
              customTextField(
                title: "Price",
                hintText: "Enter Price",
                controller: provider.bulkFromPriceCtlr,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              customTextField(
                title: "FOC",
                hintText: "Enter Foc",
                controller: provider.bulkFromFocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              customTextField(
                title: "MFOC",
                hintText: "Enter Mfoc",
                controller: provider.bulkFromMfocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              _customerStatusFromField(provider),
              _customerCategoryFromField(provider),
              _customerTypeFromField(provider),
              _vatCategoryFromField(provider),
              _searchButton(provider),
              Consumer<AdminProvider>(
                builder: (context, adminPro, child) {
                  return buildFirebaseIndexLink(
                      context, adminPro.customerFirebaseIndex);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 3. TO SECTION (CONTAINER)
  // ============================================================
  Widget _buildToContainer(AdminProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
           
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "TO",
                  style: GoogleFonts.poppins(
          
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              sizedBoxWT8,
              Text(
                "Update Target Fields",
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _regionToLockedField(provider),
              _routeToField(provider),
              _locationToField(provider),
              _sectionToField(provider),
              _salesExecutiveToField(provider),
              _buildingToField(provider),
              _buildingNumberToField(provider),
              _serviceDayToField(provider),
              customTextField(
                title: "Price",
                hintText: "Enter Price",
                controller: provider.bulkToPriceCtlr,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              customTextField(
                title: "FOC",
                hintText: "Enter Foc",
                controller: provider.bulkToFocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              customTextField(
                title: "MFOC",
                hintText: "Enter Mfoc",
                controller: provider.bulkToMfocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              _customerStatusToField(provider),
              _customerCategoryToField(provider),
              _customerTypeToField(provider),
              _vatCategoryToField(provider),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 4. DATA TABLE SECTION (CONTAINER)
  // ============================================================
  Widget _buildDataTableContainer(AdminProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Consumer2<AdminProvider, AuthProviderForAdmin>(
        builder: (context, adminPro, authPro, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Actions & "Apply Changes" Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Matching Customers",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: black1111,
                    ),
                  ),
                  if (adminPro.isEnableBulkCustomerSelection &&
                      adminPro.selectedBulkCustomerListIndex.isNotEmpty &&
                      _hasAnyValidToField(adminPro))
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2C3F9D),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        elevation: 1,
                      ),
                      onPressed: _progressState.isUpdating
                          ? null
                          : () async {
                              showConfirmationDialog(
                                context: context,
                                title: "Apply Changes",
                                message:
                                    "Are you sure you want to apply changes to ${adminPro.selectedBulkCustomerListIndex.length} selected customer(s)?",
                                confirmText: "Apply Changes",
                                confirmColor: const Color(0xff2C3F9D),
                                onConfirm: () async {
                                  await _executeNewBulkChange(
                                    adminPro: adminPro,
                                    authPro: authPro,
                                  );
                                },
                              );
                            },
                      icon: _progressState.isUpdating
                          ? const SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.check_circle_outline,
                              color: Colors.white, size: 18),
                      label: Text(
                        "Apply Changes (${adminPro.selectedBulkCustomerListIndex.length})",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Data Table Area
              Stack(
                alignment: Alignment.center,
                children: [
                  Consumer<AdminProvider>(
                    builder: (context, va, child) {
                      return _buildDataTable(
                        convertCustomerReportToRows(va.filterCustomersReportList),
                      );
                    },
                  ),
                  Consumer<AdminProvider>(
                    builder: (context, va, child) {
                      if (va.isLoadingCustomers) {
                        return Container(
                          color: Colors.white.withValues(alpha: 0.5),
                          padding: const EdgeInsets.all(40),
                          child: const CircularProgressIndicator(
                              color: blue0DED),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  bool _hasAnyValidToField(AdminProvider adminPro) {
    return (adminPro.selectedRouteTo.isNotEmpty &&
            adminPro.selectedRouteTo != 'Route') ||
        (adminPro.selectedLocationTo.isNotEmpty &&
            adminPro.selectedLocationTo != 'Location') ||
        adminPro.selectedSalesExecutiveTo != null ||
        adminPro.selectedSalesMansTo != null ||
        (adminPro.selectedBuildingTo.isNotEmpty &&
            adminPro.selectedBuildingTo != 'Building Name') ||
        adminPro.selectedBuildingNumberTo.isNotEmpty ||
        adminPro.selectedServiceDayTo.isNotEmpty ||
        adminPro.bulkToPriceCtlr.text.trim().isNotEmpty ||
        adminPro.bulkToFocCtlr.text.trim().isNotEmpty ||
        adminPro.bulkToMfocCtlr.text.trim().isNotEmpty ||
        adminPro.selectedCustomerStatusTo.isNotEmpty ||
        adminPro.selectedVatCategoryTo.isNotEmpty ||
        adminPro.selectedSectionTo.isNotEmpty ||
        adminPro.selectedCustomerCategoryTo.isNotEmpty ||
        adminPro.selectedCustomerTypeTo.isNotEmpty;
  }

  // ============================================================
  // EXECUTE BULK CHANGE WITH NEW LOGIC (Auto-Add Locations/Buildings + History)
  // ============================================================
  Future<void> _executeNewBulkChange({
    required AdminProvider adminPro,
    required AuthProviderForAdmin authPro,
  }) async {
    final List<String> customerIds =
        List<String>.from(adminPro.selectedBulkCustomerListIndex);

    if (customerIds.isEmpty) return;

    final String fromReg = adminPro.selectedRegionForCustomerReport;
    final String toReg = fromReg; // TO Region is always identical to FROM Region

    final bool success = await _bulkService.executeBulkCustomerChange(
      selectedCustomerIds: customerIds,
      fromRegion: fromReg,
      fromRoute: adminPro.selectedRouteNoForReport,
      fromLocation: adminPro.selectedLocationFrom,
      fromBuilding: adminPro.selectedBuildingFrom,
      fromBuildingNumber: adminPro.selectedBuildingNumberFrom,
      fromServiceDay: adminPro.selectedServiceDayFrom,
      fromSalesExecutive: adminPro.selectedSalesExecutive?['name'],
      fromSalesMan: adminPro.selectedSalesMans?['name'],
      fromCustomerStatus: adminPro.selectedCustomerStatusFrom,
      fromCustomerPrice: adminPro.bulkFromPriceCtlr.text.trim(),
      fromFoc: adminPro.bulkFromFocCtlr.text.trim(),
      fromMfoc: adminPro.bulkFromMfocCtlr.text.trim(),
      fromCustomerCategory: adminPro.selectedCustomerCategoryFrom,
      fromCustomerType: adminPro.selectedCustomerTypeFrom,
      fromVatCategory: adminPro.selectedVatCategoryFrom,
      fromSection: adminPro.selectedSectionFrom,
      toRegion: toReg,
      toRoute: adminPro.selectedRouteTo,
      toLocation: adminPro.selectedLocationTo,
      toBuilding: adminPro.selectedBuildingTo,
      toBuildingNumber: adminPro.selectedBuildingNumberTo,
      toServiceDay: adminPro.selectedServiceDayTo,
      toSalesExecutive: adminPro.selectedSalesExecutiveTo?['name'],
      toSalesMan: adminPro.selectedSalesMansTo?['name'],
      toCustomerPrice: adminPro.bulkToPriceCtlr.text.trim(),
      toFoc: adminPro.bulkToFocCtlr.text.trim(),
      toMfoc: adminPro.bulkToMfocCtlr.text.trim(),
      toCustomerStatus: adminPro.selectedCustomerStatusTo,
      toCustomerCategory: adminPro.selectedCustomerCategoryTo,
      toCustomerType: adminPro.selectedCustomerTypeTo,
      toVatCategory: adminPro.selectedVatCategoryTo,
      toSection: adminPro.selectedSectionTo,
      addedByName: "Admin",
      addedByPhone: authPro.mobileNumber,
      onProgressUpdate: (progress) {
        setState(() {
          _progressState = progress;
        });
      },
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Customer data updated successfully!"),
          backgroundColor: Colors.green,
        ),
      );
      // Refresh history in provider
      try {
        final newPro =
            Provider.of<BulkCustomerChangeNewProvider>(context, listen: false);
        newPro.fetchHistory(newPro.selectedRegionFilter);
      } catch (_) {}

      adminPro.isEnableBulkCustomerSelection = false;
      adminPro.selectedBulkCustomerListIndex.clear();
      adminPro.clearAllChangeScreenFilters();
      await adminPro.fetchInitialCustomersReport();
      if (mounted) back(context);
    }
  }

  // ============================================================
  // FROM fields
  // ============================================================
  Widget _regionFromField(AdminProvider provider) {
    return field(
      "Region *",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedRegionForCustomerReport,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => p.regionListForRepost,
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Region",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) {
              provider.onRegionChangedBulk(v);
              provider.selectValue('regionTo', v);
              if (provider.selectedRouteNoForReport.isNotEmpty &&
                  provider.selectedRouteNoForReport != 'Route') {
                String regId = '';
                try {
                  regId = provider.allRegionsList
                      .firstWhere((e) => e.regionName == v)
                      .regionID;
                } catch (_) {}
                if (regId.isNotEmpty) {
                  provider.fetchBuildingList(
                      regId, provider.selectedRouteNoForReport);
                  provider.fetchBuildingNumberList(
                      regId, provider.selectedRouteNoForReport);
                  provider.loadLocationsForRoute(
                      provider.selectedRouteNoForReport);
                  provider.fetchBuildingListTo(
                      regId, provider.selectedRouteNoForReport);
                  provider.fetchBuildingNumberListTo(
                      regId, provider.selectedRouteNoForReport);
                  provider.loadLocationsForRouteTo(
                      provider.selectedRouteNoForReport);
                }
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _routeFromField(AdminProvider provider) {
    return field(
      "Route",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedRegionForCustomerReport,
        builder: (context, selectedRegion, __) =>
            Selector<AdminProvider, String>(
          selector: (_, p) => p.selectedRouteNoForReport,
          builder: (_, selectedRoute, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Route",
            items: provider.getRoutesByRegionBulk(context, selectedRegion),
            selectedValue: selectedRoute,
            onSelect: (v) {
              provider.selectValue('routeFrom', v);
              String regId = '';
              try {
                regId = provider.allRegionsList
                    .firstWhere((e) =>
                        e.regionName ==
                        provider.selectedRegionForCustomerReport)
                    .regionID;
              } catch (_) {}
              if (regId.isNotEmpty && v.isNotEmpty) {
                provider.fetchBuildingListTo(regId, v);
                provider.fetchBuildingNumberListTo(regId, v);
                provider.loadLocationsForRouteTo(v);
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _locationFromField(AdminProvider provider) {
    return field(
      "Location",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedLocationFrom,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) =>
              p.locationDetailsList.map((loc) => loc.locationName).toList(),
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Location",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => provider.selectValue('locationFrom', v),
          ),
        ),
      ),
    );
  }

  String _normalizeSectionName(String raw) {
    final clean = raw.trim();
    final lower = clean.toLowerCase();
    if (lower == 'section a' || lower == 'a') return 'Section A';
    if (lower == 'section b' || lower == 'b') return 'Section B';
    return clean;
  }

  /// Builds section dropdown items with matching staff names when both
  /// Region and Route are selected.
  List<String> _buildSectionItems({
    required String region,
    required String route,
    required List<Map<String, String>> staffList,
  }) {
    final hasRegion =
        region.isNotEmpty && region != 'Region' && region != 'All';
    final hasRoute = route.isNotEmpty && route != 'Route' && route != 'All';
    if (!hasRegion || !hasRoute) {
      return const ['Section A', 'Section B'];
    }

    final Map<String, List<String>> sectionStaff = {
      'Section A': [],
      'Section B': [],
    };
    for (final staff in staffList) {
      final name = (staff['name'] ?? '').trim();
      if (name.isEmpty) continue;
      final sec = _normalizeSectionName(staff['section'] ?? '');
      if (sec.isEmpty) continue;
      sectionStaff.putIfAbsent(sec, () => []).add(name);
    }

    return sectionStaff.entries.map((entry) {
      if (entry.value.isEmpty) return entry.key;
      return '${entry.key} - ${entry.value.join(', ')}';
    }).toList();
  }

  String _extractSectionValue(String displayValue) {
    final idx = displayValue.indexOf(' - ');
    return idx == -1 ? displayValue : displayValue.substring(0, idx);
  }

  String _sectionDisplayValue(String sectionValue, List<String> items) {
    if (sectionValue.isEmpty) return '';
    return items.firstWhere(
      (item) => _extractSectionValue(item) == sectionValue,
      orElse: () => sectionValue,
    );
  }

  Widget _sectionFromField(AdminProvider provider) {
    return field(
      "Section",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedSectionFrom,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => _buildSectionItems(
            region: p.selectedRegionForCustomerReport,
            route: p.selectedRouteNoForReport,
            staffList: p.salesMan,
          ),
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Section",
            items: items,
            selectedValue: _sectionDisplayValue(selectedValue, items),
            onSelect: (v) =>
                provider.selectValue('sectionFrom', _extractSectionValue(v)),
          ),
        ),
      ),
    );
  }

  Widget _salesExecutiveFromField(AdminProvider provider) {
    return field(
      "Added By",
      child: Selector<AdminProvider, Map<String, dynamic>?>(
        selector: (_, p) => p.selectedSalesExecutive,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<Map<String, dynamic>>>(
          selector: (_, p) => p.salesExecutives,
          builder: (_, items, __) => CustomPopupDropdown2(
            isSearchable: true,
            title: "Added By",
            width: 260,
            innerWidth: 240,
            selectedValue: selectedValue,
            items: items,
            onSelect: (value) {
              final id = value['id'] ?? '';
              final name = value['name'] ?? '';
              provider.setSelectedSalesExecutive(id, name);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildingFromField(AdminProvider provider) {
    return field(
      "Building Name",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedBuildingFrom,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) =>
              _getBuildingDisplayList(p.buildingList, p.buildingNumberList),
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Building Name",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) =>
                _onBuildingSelected(v, isTo: false, provider: provider),
          ),
        ),
      ),
    );
  }

  Widget _buildingNumberFromField(AdminProvider provider) {
    return field(
      "Building Number",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedBuildingNumberFrom,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => p.buildingNumberList,
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Building Number",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => _onBuildingNumberSelected(v,
                isTo: false, provider: provider),
          ),
        ),
      ),
    );
  }

  Widget _serviceDayFromField(AdminProvider provider) {
    return field(
      "Service Day",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedServiceDayFrom,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => p.serviceDays,
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 210,
            innerWidth: 133,
            title: "Service Day",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => provider.selectValue('serviceDayFrom', v),
          ),
        ),
      ),
    );
  }

  Widget _customerStatusFromField(AdminProvider provider) {
    return field(
      "Customer Status",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerStatusFrom,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 133,
          title: "Status",
          items: const ['ACTIVE', 'INACTIVE', 'PENDING', 'VACATION', 'CANCEL'],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('fromCustomerStatus', v),
        ),
      ),
    );
  }

  Widget _customerCategoryFromField(AdminProvider provider) {
    return field(
      "Customer Category",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerCategoryFrom,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 200,
          title: "Customer Category",
          items: const [
            'Residence Customer',
            'Watchman',
            'Shop',
            'Corporate Customer',
          ],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('fromCustomerCategory', v),
        ),
      ),
    );
  }

  Widget _customerTypeFromField(AdminProvider provider) {
    return field(
      "Customer Type",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerTypeFrom,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 200,
          title: "Customer Type",
          items: const [
            'One Time Customer',
            'Pet Bottle Customer',
            'Credit Customer',
          ],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('fromCustomerType', v),
        ),
      ),
    );
  }

  Widget _vatCategoryFromField(AdminProvider provider) {
    return field(
      "VAT Category",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedVatCategoryFrom,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 133,
          title: "VAT Category",
          items: const ['INCLUDING', 'EXCLUDING'],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('fromVatCategory', v),
        ),
      ),
    );
  }

  // ============================================================
  // TO fields (Region Locked to match FROM Region)
  // ============================================================
  Widget _regionToLockedField(AdminProvider provider) {
    return field(
      "Region (Same as From)",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedRegionForCustomerReport,
        builder: (_, selectedValue, __) {
          final displayRegion =
              selectedValue.isEmpty || selectedValue == 'Region'
                  ? 'Auto (from filter)'
                  : selectedValue;
          return Container(
            height: 40,
            width: 200,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            child: Row(
              children: [
                const Icon(Icons.lock_outline, size: 16, color: Color(0xFF64748B)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    displayRegion,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF475569),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _routeToField(AdminProvider provider) {
    return field(
      "Route",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedRegionForCustomerReport,
        builder: (context, selectedRegion, __) =>
            Selector<AdminProvider, String>(
          selector: (_, p) => p.selectedRouteTo,
          builder: (_, selectedRoute, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Route",
            items: provider.getRoutesByRegion(context, selectedRegion),
            selectedValue: selectedRoute,
            onSelect: (v) => provider.selectValue('routeTo', v),
          ),
        ),
      ),
    );
  }

  Widget _locationToField(AdminProvider provider) {
    return field(
      "Location",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedLocationTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) {
            if (p.selectedRouteTo.isNotEmpty &&
                p.selectedRouteTo != 'Route' &&
                p.locationDetailsListTo.isNotEmpty) {
              return p.locationDetailsListTo
                  .map((loc) => loc.locationName)
                  .toList();
            }
            return p.locationDetailsList
                .map((loc) => loc.locationName)
                .toList();
          },
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Location",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => provider.selectValue('locationTo', v),
          ),
        ),
      ),
    );
  }

  Widget _sectionToField(AdminProvider provider) {
    return field(
      "Section",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedSectionTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => _buildSectionItems(
            region: p.selectedRegionForCustomerReport,
            route: p.selectedRouteTo,
            staffList: p.salesManTo,
          ),
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Section",
            items: items,
            selectedValue: _sectionDisplayValue(selectedValue, items),
            onSelect: (v) =>
                provider.selectValue('sectionTo', _extractSectionValue(v)),
          ),
        ),
      ),
    );
  }

  Widget _salesExecutiveToField(AdminProvider provider) {
    return field(
      "Added By",
      child: Selector<AdminProvider, Map<String, dynamic>?>(
        selector: (_, p) => p.selectedSalesExecutiveTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<Map<String, dynamic>>>(
          selector: (_, p) => p.salesExecutivesTo,
          builder: (_, items, __) => CustomPopupDropdown2(
            isSearchable: true,
            title: "Added By",
            width: 260,
            innerWidth: 240,
            selectedValue: selectedValue,
            items: items,
            onSelect: (value) {
              final id = value['id'] ?? '';
              final name = value['name'] ?? '';
              provider.setSelectedSalesExecutiveTo(id, name);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildingToField(AdminProvider provider) {
    return field(
      "Building Name",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedBuildingTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) {
            if (p.selectedRouteTo.isNotEmpty &&
                p.selectedRouteTo != 'Route' &&
                p.buildingListTo.isNotEmpty) {
              return _getBuildingDisplayList(
                  p.buildingListTo, p.buildingNumberListTo);
            }
            return _getBuildingDisplayList(
                p.buildingList, p.buildingNumberList);
          },
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Building Name",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) =>
                _onBuildingSelected(v, isTo: true, provider: provider),
          ),
        ),
      ),
    );
  }

  Widget _buildingNumberToField(AdminProvider provider) {
    return field(
      "Building Number",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedBuildingNumberTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) {
            if (p.selectedRouteTo.isNotEmpty &&
                p.selectedRouteTo != 'Route' &&
                p.buildingNumberListTo.isNotEmpty) {
              return p.buildingNumberListTo;
            }
            return p.buildingNumberList;
          },
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Building Number",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => _onBuildingNumberSelected(v,
                isTo: true, provider: provider),
          ),
        ),
      ),
    );
  }

  Widget _serviceDayToField(AdminProvider provider) {
    return field(
      "Service Day",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedServiceDayTo,
        builder: (_, selectedValue, __) =>
            Selector<AdminProvider, List<String>>(
          selector: (_, p) => p.serviceDays,
          shouldRebuild: (a, b) => !_listEq(a, b),
          builder: (_, items, __) => CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Service Day",
            items: items,
            selectedValue: selectedValue,
            onSelect: (v) => provider.selectValue('serviceDayTo', v),
          ),
        ),
      ),
    );
  }

  Widget _customerStatusToField(AdminProvider provider) {
    return field(
      "Customer Status",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerStatusTo,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 133,
          title: "Status",
          items: const ['ACTIVE', 'INACTIVE', 'PENDING', 'VACATION', 'CANCEL'],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('toCustomerStatus', v),
        ),
      ),
    );
  }

  Widget _customerCategoryToField(AdminProvider provider) {
    return field(
      "Customer Category",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerCategoryTo,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 133,
          title: "Customer Category",
          items: const [
            'Residence Customer',
            'Watchman',
            'Shop',
            'Corporate Customer',
          ],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('toCustomerCategory', v),
        ),
      ),
    );
  }

  Widget _customerTypeToField(AdminProvider provider) {
    return field(
      "Customer Type",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedCustomerTypeTo,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 133,
          title: "Customer Type",
          items: const [
            'One Time Customer',
            'Pet Bottle Customer',
            'Credit Customer',
          ],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('toCustomerType', v),
        ),
      ),
    );
  }

  Widget _vatCategoryToField(AdminProvider provider) {
    return field(
      "VAT Category",
      child: Selector<AdminProvider, String>(
        selector: (_, p) => p.selectedVatCategoryTo,
        builder: (_, selectedValue, __) => CustomPopupDropdown(
          isSearchable: true,
          width: 210,
          innerWidth: 200,
          title: "VAT Category",
          items: const ['INCLUDING', 'EXCLUDING'],
          selectedValue: selectedValue,
          onSelect: (v) => provider.selectValue('toVatCategory', v),
        ),
      ),
    );
  }

  // ============================================================
  // Buttons
  // ============================================================
  Widget _searchButton(AdminProvider provider) {
    return Selector<AdminProvider, bool>(
      selector: (_, p) => p.isLoadingCustomers,
      builder: (context, isLoading, _) {
        return ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff2C3F9D),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
          onPressed: isLoading
              ? null
              : () {
                  if (provider.selectedRegionForCustomerReport.isEmpty ||
                      provider.selectedRegionForCustomerReport == 'Region' ||
                      provider.selectedRegionForCustomerReport == 'All') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            "Please select a valid Region from the filter first!"),
                        backgroundColor: Colors.orange,
                      ),
                    );
                    return;
                  }

                  provider.removeBulkCustomerAllIndex();
                  provider.totalPossibleDocCount = 0;
                  provider.isEnableBulkCustomerSelection = false;
                  provider.bulkSerachController.clear();
                  provider.fetchInitialChangedCustomersReport(
                    mfoc: provider.bulkFromMfocCtlr.text.trim(),
                    foc: provider.bulkFromFocCtlr.text.trim(),
                    salesExecutiveQuery:
                        provider.selectedSalesExecutive?['name'],
                    salesManQuery: provider.selectedSalesMans?['name'],
                    regionQuery: provider.selectedRegionForCustomerReport,
                    serviceDayQuery: provider.selectedServiceDayFrom,
                    routeNumber: provider.selectedRouteNoForReport,
                    building: provider.selectedBuildingFrom,
                    buildingNumber: provider.selectedBuildingNumberFrom,
                    location: provider.selectedLocationFrom,
                    customerPrice: provider.bulkFromPriceCtlr.text.trim(),
                    customerStatus: provider.selectedCustomerStatusFrom,
                    customerCategory: provider.selectedCustomerCategoryFrom,
                    customerType: provider.selectedCustomerTypeFrom,
                    customerVatCategory: provider.selectedVatCategoryFrom,
                    section: provider.selectedSectionFrom,
                  );
                },
          icon: isLoading
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(Icons.search, color: Colors.white, size: 18),
          label: Text(
            isLoading ? "Searching..." : "Search",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        );
      },
    );
  }

  Widget _clearAllButton(AdminProvider provider) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: Colors.red.shade600,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.red.shade200),
        ),
      ),
      onPressed: () {
        provider.removeBulkCustomerAllIndex();
        provider.totalPossibleDocCount = 0;
        provider.isEnableBulkCustomerSelection = false;
        provider.clearAllChangeScreenFilters();
      },
      icon: const Icon(Icons.clear_all, size: 16, color: Colors.red),
      label: Text(
        "Clear All",
        style: GoogleFonts.poppins(
          color: Colors.red.shade700,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  // ============================================================
  // Data Table with Search & Select All Count
  // ============================================================
  Widget _buildDataTable(List<List<String>> rows) {
    final headers = [
      "SL",
      "Region",
      "Routes",
      'Building Name',
      'Number',
      'Location',
      'Floor',
      'Room',
      "Customer Category",
      "Customer Type",
      "Customer Name",
      "Customer ID",
      'Section',
      'Added By',
      "Phone Number",
      "Service Day",
      "DSR Bottles",
      "Price",
      "FOC",
      "MFOC",
      'VAT Category',
      'Status',
    ];

    return Consumer<AdminProvider>(builder: (context, adminPro, child) {
      var isAllSelected = adminPro.customersDocCount > 0 &&
          adminPro.selectedBulkCustomerListIndex.length ==
              adminPro.customersDocCount;
      var selectedCount = adminPro.selectedBulkCustomerListIndex.length;
      var totalCount = adminPro.customersDocCount;

      if (rows.isEmpty) {
        return Column(
          children: [
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildSearchInput(adminPro),
              ],
            ),
            const SizedBox(height: 30),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text('No Data Found!',
                    style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w600,
                        fontSize: 14)),
              ),
            ),
          ],
        );
      }

      return Column(
        children: [
          Row(
            children: [
              // SELECT ALL BUTTON WITH EXACT COUNT: "Select all (0 selected | Total X)"
              adminPro.isEnableBulkCustomerSelection
                  ? InkWell(
                      onTap: isAllSelected || adminPro.isSelectAllBulkCustomer
                          ? null
                          : () {
                              adminPro.selectAllCustomersIdApi(
                                mFoc: adminPro.bulkFromMfocCtlr.text.trim(),
                                foc: adminPro.bulkFromFocCtlr.text.trim(),
                                salesExecutiveQuery:
                                    adminPro.selectedSalesExecutive?['name'],
                                salesManQuery:
                                    adminPro.selectedSalesMans?['name'],
                                regionQuery:
                                    adminPro.selectedRegionForCustomerReport,
                                serviceDayQuery:
                                    adminPro.selectedServiceDayFrom,
                                routeNumber: adminPro.selectedRouteNoForReport,
                                building: adminPro.selectedBuildingFrom,
                                buildingNumber:
                                    adminPro.selectedBuildingNumberFrom,
                                location: adminPro.selectedLocationFrom,
                                customerPrice:
                                    adminPro.bulkFromPriceCtlr.text.trim(),
                                customerStatus:
                                    adminPro.selectedCustomerStatusFrom,
                                customerCategory:
                                    adminPro.selectedCustomerCategoryFrom,
                                customerType: adminPro.selectedCustomerTypeFrom,
                                customerVatCategory:
                                    adminPro.selectedVatCategoryFrom,
                                section: adminPro.selectedSectionFrom,
                              );
                            },
                      child: Container(
                        height: 34,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: isAllSelected ? blue3F9D : const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isAllSelected
                                ? blue3F9D
                                : const Color(0xFFC7D2FE),
                          ),
                        ),
                        child: adminPro.isSelectAllBulkCustomer
                            ? SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  color: isAllSelected ? Colors.white : blue3F9D,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                "Select all ($selectedCount selected | Total $totalCount)",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isAllSelected
                                      ? Colors.white
                                      : const Color(0xFF3730A3),
                                ),
                              ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        adminPro.enableSelectionBulkCustomer();
                      },
                      child: Container(
                        height: 34,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: whiteF3F3,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Text(
                          "Select",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: black5454,
                          ),
                        ),
                      ),
                    ),
              const SizedBox(width: 8),
              if (adminPro.selectedBulkCustomerListIndex.isNotEmpty)
                InkWell(
                  onTap: adminPro.isSelectAllBulkCustomer
                      ? null
                      : () {
                          adminPro.removeBulkCustomerAllIndex();
                        },
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: whiteF3F3,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      "Unselect all",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: black5454,
                      ),
                    ),
                  ),
                ),
              const Spacer(),
              _buildSearchInput(adminPro),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE2E8F0)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: IntrinsicWidth(
                child: Table(
                  border: const TableBorder.symmetric(
                    inside: BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  defaultColumnWidth: const IntrinsicColumnWidth(),
                  children: [
                    TableRow(
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F5F9),
                      ),
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(10.0),
                          child: SizedBox.shrink(),
                        ),
                        ...headers.map(
                          (h) => Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Text(
                              h,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: const Color(0xFF334155),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    ...rows.asMap().entries.map((entry) {
                      List<String> r = entry.value;
                      final customerId = r.last;
                      var isSelected = adminPro.selectedBulkCustomerListIndex
                          .contains(customerId);

                      return TableRow(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFEEF2FF)
                              : Colors.transparent,
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: adminPro.isEnableBulkCustomerSelection
                                  ? Checkbox(
                                      value: isSelected,
                                      activeColor: const Color(0xff2C3F9D),
                                      onChanged: (value) {
                                        adminPro.addBulkCustomerSelectedIndex(
                                          customerId,
                                        );
                                      },
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(3),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ),
                          ...r.take(r.length - 1).map(
                                (cell) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  child: Text(
                                    cell,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: isSelected
                                          ? const Color(0xFF1E1B4B)
                                          : black1111,
                                    ),
                                  ),
                                ),
                              ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSearchInput(AdminProvider adminPro) {
    return Row(
      children: [
        Tooltip(
          message: "Search customer code, id, name or Phone number",
          child: Container(
            height: 38,
            width: 280,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            child: TextFormField(
              controller: adminPro.bulkSerachController,
              maxLines: 1,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                hintText: "Search name, ID, phone...",
                hintStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.black45,
                  fontWeight: FontWeight.w400,
                ),
                prefixIcon:
                    const Icon(Icons.search, size: 18, color: Colors.black45),
                suffixIcon: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: adminPro.bulkSerachController,
                  builder: (context, value, _) {
                    if (value.text.isEmpty) return const SizedBox.shrink();
                    return IconButton(
                      icon: const Icon(Icons.close,
                          size: 16, color: Colors.black45),
                      splashRadius: 14,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        adminPro.bulkSerachController.clear();
                        adminPro.fetchInitialChangedCustomersReport(
                          mfoc: adminPro.bulkFromMfocCtlr.text.trim(),
                          foc: adminPro.bulkFromFocCtlr.text.trim(),
                          salesExecutiveQuery:
                              adminPro.selectedSalesExecutive?['name'],
                          salesManQuery: adminPro.selectedSalesMans?['name'],
                          regionQuery: adminPro.selectedRegionForCustomerReport,
                          serviceDayQuery: adminPro.selectedServiceDayFrom,
                          routeNumber: adminPro.selectedRouteNoForReport,
                          building: adminPro.selectedBuildingFrom,
                          buildingNumber: adminPro.selectedBuildingNumberFrom,
                          location: adminPro.selectedLocationFrom,
                          section: adminPro.selectedSectionFrom,
                          customerPrice: adminPro.bulkFromPriceCtlr.text.trim(),
                          customerStatus: adminPro.selectedCustomerStatusFrom,
                          customerCategory:
                              adminPro.selectedCustomerCategoryFrom,
                          customerType: adminPro.selectedCustomerTypeFrom,
                          customerVatCategory: adminPro.selectedVatCategoryFrom,
                        );
                      },
                    );
                  },
                ),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              onChanged: (v) {
                if (v == '') {
                  adminPro.fetchInitialChangedCustomersReport(
                    mfoc: adminPro.bulkFromMfocCtlr.text.trim(),
                    foc: adminPro.bulkFromFocCtlr.text.trim(),
                    salesExecutiveQuery:
                        adminPro.selectedSalesExecutive?['name'],
                    salesManQuery: adminPro.selectedSalesMans?['name'],
                    regionQuery: adminPro.selectedRegionForCustomerReport,
                    serviceDayQuery: adminPro.selectedServiceDayFrom,
                    routeNumber: adminPro.selectedRouteNoForReport,
                    building: adminPro.selectedBuildingFrom,
                    buildingNumber: adminPro.selectedBuildingNumberFrom,
                    location: adminPro.selectedLocationFrom,
                    customerPrice: adminPro.bulkFromPriceCtlr.text.trim(),
                    customerStatus: adminPro.selectedCustomerStatusFrom,
                    customerCategory: adminPro.selectedCustomerCategoryFrom,
                    customerType: adminPro.selectedCustomerTypeFrom,
                    customerVatCategory: adminPro.selectedVatCategoryFrom,
                  );
                }
              },
            ),
          ),
        ),
        const SizedBox(width: 6),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff2C3F9D),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          ),
          onPressed: adminPro.isLoadingCustomers
              ? null
              : () {
                  adminPro.fetchInitialChangedCustomersReport(
                    queryText: adminPro.bulkSerachController.text,
                    mfoc: adminPro.bulkFromMfocCtlr.text.trim(),
                    foc: adminPro.bulkFromFocCtlr.text.trim(),
                    salesExecutiveQuery:
                        adminPro.selectedSalesExecutive?['name'],
                    salesManQuery: adminPro.selectedSalesMans?['name'],
                    regionQuery: adminPro.selectedRegionForCustomerReport,
                    serviceDayQuery: adminPro.selectedServiceDayFrom,
                    routeNumber: adminPro.selectedRouteNoForReport,
                    building: adminPro.selectedBuildingFrom,
                    buildingNumber: adminPro.selectedBuildingNumberFrom,
                    location: adminPro.selectedLocationFrom,
                    section: adminPro.selectedSectionFrom,
                    customerPrice: adminPro.bulkFromPriceCtlr.text.trim(),
                    customerStatus: adminPro.selectedCustomerStatusFrom,
                    customerCategory: adminPro.selectedCustomerCategoryFrom,
                    customerType: adminPro.selectedCustomerTypeFrom,
                    customerVatCategory: adminPro.selectedVatCategoryFrom,
                  );
                },
          child: adminPro.isLoadingCustomers
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Icon(Icons.search, color: Colors.white, size: 18),
        ),
      ],
    );
  }

  // ============================================================
  // Building Helpers (Display Building Name only without Building Number)
  // ============================================================
  List<String> _getBuildingDisplayList(
      List<String> names, [List<String>? numbers]) {
    List<String> items = [];
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      if (name.isEmpty || name == 'Building Name') continue;
      if (!items.contains(name)) {
        items.add(name);
      }
    }
    return items;
  }

  void _onBuildingSelected(String selected,
      {required bool isTo, required AdminProvider provider}) {
    final name = selected.trim();
    if (isTo) {
      provider.selectValue('buildingTo', name);
    } else {
      provider.selectValue('buildingFrom', name);
    }
  }

  void _onBuildingNumberSelected(String selectedNumber,
      {required bool isTo, required AdminProvider provider}) {
    if (isTo) {
      provider.selectValue('buildingNumberTo', selectedNumber);
      if (provider.selectedBuildingTo.isEmpty ||
          provider.selectedBuildingTo == 'Building Name') {
        final names = provider.selectedRouteTo.isNotEmpty &&
                provider.selectedRouteTo != 'Route' &&
                provider.buildingListTo.isNotEmpty
            ? provider.buildingListTo
            : provider.buildingList;
        final numbers = provider.selectedRouteTo.isNotEmpty &&
                provider.selectedRouteTo != 'Route' &&
                provider.buildingNumberListTo.isNotEmpty
            ? provider.buildingNumberListTo
            : provider.buildingNumberList;
        final idx = numbers.indexOf(selectedNumber);
        if (idx != -1 && idx < names.length) {
          provider.selectValue('buildingTo', names[idx]);
        }
      }
    } else {
      provider.selectValue('buildingNumberFrom', selectedNumber);
      if (provider.selectedBuildingFrom.isEmpty ||
          provider.selectedBuildingFrom == 'Building Name') {
        final idx = provider.buildingNumberList.indexOf(selectedNumber);
        if (idx != -1 && idx < provider.buildingList.length) {
          provider.selectValue('buildingFrom', provider.buildingList[idx]);
        }
      }
    }
  }

  // ============================================================
  // Helpers
  // ============================================================
  List<List<String>> convertCustomerReportToRows(
      List<CustomerReportModel> reports) {
    return reports.map((report) {
      String customerType = report.petBottleCustomer == 'YES'
          ? 'Pet Bottle Customer'
          : report.oneTimeCustomer == 'YES'
              ? 'One Time Customer'
              : report.creditCustomer == 'YES'
                  ? 'Credit Customer'
                  : '';
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.buildingName,
        report.buildingNumber,
        report.location,
        report.floor,
        report.roomNumber,
        report.customerCategory,
        customerType,
        report.customerName,
        report.customerCode == '' ? report.customerId : report.customerCode,
        report.section,
        report.salesexecutive,
        report.customerPhone,
        report.serviceDay
            .map((day) =>
                {
                  'Monday': 'Mon',
                  'Tuesday': 'Tue',
                  'Wednesday': 'Wed',
                  'Thursday': 'Thu',
                  'Friday': 'Fri',
                  'Saturday': 'Sat',
                  'Sunday': 'Sun',
                }[day] ??
                day)
            .join(', '),
        report.dsrBottles.toString(),
        report.customerPrice.toString(),
        report.foc,
        report.mFoc,
        report.taxCategory,
        report.customerStatus,
        report.customerId,
      ];
    }).toList();
  }

  Widget field(String title, {required Widget child}) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: grey5454,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }
}

// ============================================================
// Firebase Index Link Helper
// ============================================================
Widget buildFirebaseIndexLink(BuildContext context, String errorText) {
  final urlMatch = RegExp(r'https?://[^\s]+').firstMatch(errorText);

  if (urlMatch == null) {
    return const SizedBox.shrink();
  }

  final link = urlMatch.group(0)!;

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Missing Firestore index. Tap below to create it:",
          style: TextStyle(color: Colors.redAccent, fontSize: 13),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 40,
          child: SingleChildScrollView(
            child: InkWell(
              onTap: () async {
                final uri = Uri.parse(link);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Could not open link")),
                    );
                  }
                }
              },
              child: Text(
                link,
                style: const TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

// ============================================================
// Pagination Customer Widget
// ============================================================
class PaginationCustomerWidget extends StatelessWidget {
  const PaginationCustomerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchChangeCustomersReportAtPage(
              mFoc: provider.bulkFromMfocCtlr.text.trim(),
              foc: provider.bulkFromFocCtlr.text.trim(),
              pageIndex,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice: provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
              section: provider.selectedSectionFrom,
            );
          },
          onPreviousPage: () {
            provider.fetchChangeCustomersReportAtPage(
              mFoc: provider.bulkFromMfocCtlr.text.trim(),
              foc: provider.bulkFromFocCtlr.text.trim(),
              provider.customersCurrentPageIndex - 1,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice: provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
              section: provider.selectedSectionFrom,
            );
          },
          onNextPage: (callType) {
            provider.fetchChangeCustomersReportAtPage(
              mFoc: provider.bulkFromMfocCtlr.text.trim(),
              foc: provider.bulkFromFocCtlr.text.trim(),
              provider.customersCurrentPageIndex + 1,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice: provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
              section: provider.selectedSectionFrom,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}

// ============================================================
// Confirmation Dialog
// ============================================================
Future<void> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required Color confirmColor,
  required VoidCallback onConfirm,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: confirmColor),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child:
                Text(confirmText, style: const TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}
