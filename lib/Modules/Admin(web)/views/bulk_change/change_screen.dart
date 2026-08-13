import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/bulk_change/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../models/adminModels.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';

// ============================================================
// ChangeScreen
// - The two Wrap sections (From / To filters) use scoped
//   Selector widgets, each rebuilding only for its own field.
// - Everything AFTER the Wrap widgets (Change button, results
//   table, search row, pagination) is restored to the original
//   ("old") logic/behavior — including the separate
//   "Sales Executive" / "Salesman" columns.
// ============================================================
class ChangeScreen extends StatelessWidget {
  ChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AdminProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => back(context),
                          child: const Icon(Icons.arrow_back),
                        ),
                        sizedBoxWT8,
                        Text(
                          "Change",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT18,
                    Text("From",
                        style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w600,
                            fontSize: 16)),
                    sizedBoxHT10,
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _regionFromField(provider),
                        _routeFromField(provider),
                        _locationFromField(provider),
                        _sectionFromField(provider),
                        _salesExecutiveFromField(provider),
                        // _salesmanFromField(provider),
                        _buildingFromField(provider),
                        _buildingNumberFromField(provider),
                        _serviceDayFromField(provider),
                        customTextField(
                          title: "Price",
                          hintText: "Enter Price",
                          controller: provider.bulkFromPriceCtlr,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*')),
                          ],
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                        ),
                        customTextField(
                          title: "FOC",
                          hintText: "Enter Foc",
                          controller: provider.bulkFromFocCtlr,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        customTextField(
                          title: "MFOC",
                          hintText: "Enter Mfoc",
                          controller: provider.bulkFromMfocCtlr,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        _customerStatusFromField(provider),
                        _customerCategoryFromField(provider),
                        _customerTypeFromField(provider),
                        _vatCategoryFromField(provider),
                        _SearchButton(provider: provider),
                        const SizedBox(width: 10),
                        _RefreshButton(provider: provider),
                        _ClearAllButton(provider: provider),
                        Consumer<AdminProvider>(
                          builder: (context, adminPro, child) {
                            return buildFirebaseIndexLink(
                                context, adminPro.customerFirebaseIndex);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Text("To",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600, fontSize: 16)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 15,
                      runSpacing: 15,
                      children: [
                        _regionToField(provider),
                        _routeToField(provider),
                        _locationToField(provider),
                        _sectionToField(provider),
                        _salesExecutiveToField(provider),
                        // _salesmanToField(provider),
                        _buildingToField(provider),
                        _buildingNumberToField(provider),
                        _serviceDayToField(provider),
                        customTextField(
                          title: "Price",
                          hintText: "Enter Price",
                          controller: provider.bulkToPriceCtlr,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*')),
                          ],
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                        ),
                        customTextField(
                          title: "FOC",
                          hintText: "Enter Foc",
                          controller: provider.bulkToFocCtlr,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        customTextField(
                          title: "MFOC",
                          hintText: "Enter Mfoc",
                          controller: provider.bulkToMfocCtlr,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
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

                    // ================================================
                    // EVERYTHING BELOW THIS POINT IS THE OLD/ORIGINAL
                    // LOGIC, restored as-is (wrapped in a Consumer so
                    // it behaves exactly like the original screen).
                    // ================================================
                    const SizedBox(height: 20),
                    const SizedBox(height: 20),
                    Consumer<AdminProvider>(
                      builder: (context, provider, _) {
                        return Column(
                          children: [
                            if ((provider.isEnableBulkCustomerSelection &&
                                provider
                                    .selectedBulkCustomerListIndex
                                    .isNotEmpty) &&
                                (((provider.selectedRegionForCustomerReport
                                    .isNotEmpty &&
                                    provider.selectedRegionForCustomerReport !=
                                        'Region')) ||
                                    provider.bulkFromPriceCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider.bulkFromFocCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider.bulkFromMfocCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider
                                        .selectedCustomerStatusFrom
                                        .isNotEmpty ||
                                    provider.selectedRouteNoForReport
                                        .isNotEmpty ||
                                    provider.selectedLocationFrom
                                        .isNotEmpty ||
                                    provider.selectedSalesExecutive != null ||
                                    provider.selectedSalesMans != null ||
                                    provider.selectedBuildingFrom
                                        .isNotEmpty ||
                                    provider.selectedBuildingNumberFrom
                                        .isNotEmpty ||
                                    provider.selectedServiceDayFrom
                                        .isNotEmpty ||
                                    provider.selectedVatCategoryFrom
                                        .isNotEmpty ||
                                    provider.selectedSectionFrom
                                        .isNotEmpty ||
                                    provider.selectedCustomerCategoryFrom
                                        .isNotEmpty ||
                                    provider.selectedCustomerTypeFrom
                                        .isNotEmpty) &&
                                (((provider.selectedRegionTo.isNotEmpty &&
                                    provider.selectedRegionTo != 'Region')) ||
                                    provider.selectedRouteTo.isNotEmpty ||
                                    provider.selectedLocationTo.isNotEmpty ||
                                    provider.selectedSalesExecutiveTo !=
                                        null ||
                                    provider.selectedSalesMansTo != null ||
                                    provider.selectedBuildingTo.isNotEmpty ||
                                    provider.selectedBuildingNumberTo
                                        .isNotEmpty ||
                                    provider.selectedServiceDayTo
                                        .isNotEmpty ||
                                    provider.bulkToPriceCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider.bulkToFocCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider.bulkToMfocCtlr.text
                                        .trim()
                                        .isNotEmpty ||
                                    provider.selectedCustomerStatusTo
                                        .isNotEmpty ||
                                    provider.selectedVatCategoryTo
                                        .isNotEmpty ||
                                    provider.selectedSectionTo.isNotEmpty ||
                                    provider.selectedCustomerCategoryTo
                                        .isNotEmpty ||
                                    provider.selectedCustomerTypeTo
                                        .isNotEmpty))
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xff2C3F9D),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(25)),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30, vertical: 12),
                                  ),
                                  onPressed: provider.isUpdatingBulkChange
                                      ? null
                                      : () async {
                                    showConfirmationDialog(
                                      context: context,
                                      title: "Change Customer Data",
                                      message:
                                      "Are you sure you want to change the customer data?",
                                      confirmText: "Change",
                                      confirmColor:
                                      const Color(0xff2C3F9D),
                                      onConfirm: () async {
                                        final prefs = await SharedPreferences
                                            .getInstance();

                                        String? adminName =
                                        prefs.getString('adminName');
                                        await provider.changeCustomers(
                                          addedByName: adminName ?? "Admin",
                                          addedByPhone: '',
                                          fromRegion: provider
                                              .selectedRegionForCustomerReport,
                                          fromRoute: provider
                                              .selectedRouteNoForReport,
                                          fromLocation:
                                          provider.selectedLocationFrom,
                                          fromBuilding:
                                          provider.selectedBuildingFrom,
                                          fromBuildingNumber: provider
                                              .selectedBuildingNumberFrom,
                                          fromSalesExecutive: provider
                                              .selectedSalesExecutive?[
                                          'name'],
                                          fromSalesMan: provider
                                              .selectedSalesMans?['name'],
                                          fromServiceDay: provider
                                              .selectedServiceDayFrom,
                                          fromCustomerStatus: provider
                                              .selectedCustomerStatusFrom,
                                          fromCustomerPrice: provider
                                              .bulkFromPriceCtlr.text
                                              .trim(),
                                          fromFoc: provider
                                              .bulkFromFocCtlr.text
                                              .trim(),
                                          fromMfoc: provider
                                              .bulkFromMfocCtlr.text
                                              .trim(),
                                          fromCustomerCategory: provider
                                              .selectedCustomerCategoryFrom,
                                          fromCustomerType: provider
                                              .selectedCustomerTypeFrom,
                                          fromVatCategory: provider
                                              .selectedVatCategoryFrom,
                                          fromSection:
                                          provider.selectedSectionFrom,
                                          toRegion:
                                          provider.selectedRegionTo,
                                          toRoute: provider.selectedRouteTo,
                                          toLocation:
                                          provider.selectedLocationTo,
                                          toBuilding:
                                          provider.selectedBuildingTo,
                                          toBuildingNumber: provider
                                              .selectedBuildingNumberTo,
                                          toSalesExecutive: provider
                                              .selectedSalesExecutiveTo?[
                                          'name'],
                                          toSalesMan: provider
                                              .selectedSalesMansTo?['name'],
                                          toServiceDay:
                                          provider.selectedServiceDayTo,
                                          context: context,
                                          toCustomerPrice: provider
                                              .bulkToPriceCtlr.text
                                              .trim(),
                                          toFoc: provider
                                              .bulkToFocCtlr.text
                                              .trim(),
                                          toMfoc: provider
                                              .bulkToMfocCtlr.text
                                              .trim(),
                                          toCustomerStatus: provider
                                              .selectedCustomerStatusTo,
                                          toCustomerCategory: provider
                                              .selectedCustomerCategoryTo,
                                          toCustomerType: provider
                                              .selectedCustomerTypeTo,
                                          toVatCategory: provider
                                              .selectedVatCategoryTo,
                                          toSection:
                                          provider.selectedSectionTo,
                                        );
                                      },
                                    );
                                  },
                                  child: provider.isUpdatingBulkChange
                                      ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : Text("Change",
                                      style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight:
                                          FontWeight.w600)),
                                ),
                              ),
                            // 🔹 Table & Loading Area
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Consumer<AdminProvider>(
                                  builder: (context, va, child) {
                                    return _buildDataTable(
                                      convertCustomerReportToRows(
                                          va.filterCustomersReportList),
                                    );
                                  },
                                ),
                                Consumer<AdminProvider>(
                                  builder: (context, va, child) {
                                    if (va.isLoadingCustomers) {
                                      return Container(
                                        color: Colors.white.withOpacity(0.5),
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
                    const SizedBox(height: 30),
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
    );
  }
}

// ============================================================
// Shared small helpers
// ============================================================
Widget field(String title, {required Widget child}) {
  return SizedBox(
    width: 260,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: GoogleFonts.poppins(
                color: grey5454, fontWeight: FontWeight.w400, fontSize: 12)),
        const SizedBox(height: 2),
        child,
      ],
    ),
  );
}

Widget textField(String value) {
  return Container(
    height: 40,
    alignment: Alignment.centerLeft,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: whiteF5F5,
      boxShadow: [
        BoxShadow(
          spreadRadius: 0,
          color: cl000000.withOpacity(0.04),
          blurRadius: 15,
          offset: const Offset(0, 0),
        ),
      ],
    ),
    child: Text(value,
        style: GoogleFonts.poppins(fontSize: 14, color: Colors.black)),
  );
}

bool _listEq(List<String> a, List<String> b) => listEquals(a, b);

// ============================================================
// FROM fields — each Selector is scoped to exactly what it needs.
// ============================================================
Widget _regionFromField(AdminProvider provider) {
  return field(
    "Region",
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
              onSelect: (v) => provider.onRegionChangedBulk(v),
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
              onSelect: (v) => provider.selectValue('routeFrom', v),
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

Widget _sectionFromField(AdminProvider provider) {
  return field(
    "Section",
    child: Selector<AdminProvider, String>(
      selector: (_, p) => p.selectedSectionFrom,
      builder: (_, selectedValue, __) => CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Section",
        items: const ['Section A', 'Section B'],
        selectedValue: selectedValue,
        onSelect: (v) => provider.selectValue('sectionFrom', v),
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

Widget _salesmanFromField(AdminProvider provider) {
  return field(
    "Salesman",
    child: Selector<AdminProvider, Map<String, dynamic>?>(
      selector: (_, p) => p.selectedSalesMans,
      builder: (_, selectedValue, __) =>
          Selector<AdminProvider, List<Map<String, dynamic>>>(
            selector: (_, p) => p.salesMan,
            builder: (_, items, __) => CustomPopupDropdown2(
              isSearchable: true,
              title: "Salesman",
              width: 260,
              innerWidth: 240,
              selectedValue: selectedValue,
              items: items,
              onSelect: (value) => provider.setSelectedSalesMan(value),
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
            selector: (_, p) => p.buildingList,
            shouldRebuild: (a, b) => !_listEq(a, b),
            builder: (_, items, __) => CustomPopupDropdown(
              isSearchable: true,
              width: 200,
              innerWidth: 133,
              title: "Building Name",
              items: items,
              selectedValue: selectedValue,
              onSelect: (v) => provider.selectValue('buildingFrom', v),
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
              onSelect: (v) => provider.selectValue('buildingNumberFrom', v),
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
// TO fields — same pattern, mirrored.
// ============================================================
Widget _regionToField(AdminProvider provider) {
  return field(
    "Region",
    child: Selector<AdminProvider, String>(
      selector: (_, p) => p.selectedRegionTo,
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
              onSelect: (v) => provider.selectValue('regionTo', v),
            ),
          ),
    ),
  );
}

Widget _routeToField(AdminProvider provider) {
  return field(
    "Route",
    child: Selector<AdminProvider, String>(
      selector: (_, p) => p.selectedRegionTo,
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
            selector: (_, p) => p.locationDetailsListTo
                .map((loc) => loc.locationName)
                .toList(),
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
      builder: (_, selectedValue, __) => CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Section",
        items: const ['Section A', 'Section B'],
        selectedValue: selectedValue,
        onSelect: (v) => provider.selectValue('sectionTo', v),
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

Widget _salesmanToField(AdminProvider provider) {
  return field(
    "Salesman",
    child: Selector<AdminProvider, Map<String, dynamic>?>(
      selector: (_, p) => p.selectedSalesMansTo,
      builder: (_, selectedValue, __) =>
          Selector<AdminProvider, List<Map<String, dynamic>>>(
            selector: (_, p) => p.salesManTo,
            builder: (_, items, __) => CustomPopupDropdown2(
              isSearchable: true,
              title: "Salesman",
              width: 260,
              innerWidth: 240,
              selectedValue: selectedValue,
              items: items,
              onSelect: (value) => provider.setSelectedSalesManTo(value),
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
            selector: (_, p) => p.buildingListTo,
            shouldRebuild: (a, b) => !_listEq(a, b),
            builder: (_, items, __) => CustomPopupDropdown(
              isSearchable: true,
              width: 200,
              innerWidth: 133,
              title: "Building Name",
              items: items,
              selectedValue: selectedValue,
              onSelect: (v) => provider.selectValue('buildingTo', v),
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
            selector: (_, p) => p.buildingNumberListTo,
            shouldRebuild: (a, b) => !_listEq(a, b),
            builder: (_, items, __) => CustomPopupDropdown(
              isSearchable: true,
              width: 200,
              innerWidth: 133,
              title: "Building Number",
              items: items,
              selectedValue: selectedValue,
              onSelect: (v) => provider.selectValue('buildingNumberTo', v),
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
// Buttons (From-row actions)
// ============================================================
class _SearchButton extends StatelessWidget {
  final AdminProvider provider;
  const _SearchButton({required this.provider});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff2C3F9D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),
      onPressed: () {
        provider.removeBulkCustomerAllIndex();
        provider.totalPossibleDocCount = 0;
        provider.isEnableBulkCustomerSelection = false;
        provider.bulkSerachController.clear();
        provider.fetchInitialChangedCustomersReport(
          mfoc: provider.bulkFromMfocCtlr.text.trim(),
          foc: provider.bulkFromFocCtlr.text.trim(),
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
      icon: const Icon(Icons.search, color: Colors.white),
      label: Text("Search", style: GoogleFonts.poppins(color: Colors.white)),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  final AdminProvider provider;
  const _RefreshButton({required this.provider});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        provider.removeBulkCustomerAllIndex();
        provider.totalPossibleDocCount = 0;
        provider.isEnableBulkCustomerSelection = false;
        provider.refreshChangeScreenFilters();
      },
      icon: const Icon(Icons.refresh),
    );
  }
}
Widget buildFirebaseIndexLink(BuildContext context, String errorText) {
  final urlMatch = RegExp(r'https?://[^\s]+').firstMatch(errorText);

  if (urlMatch == null) {
    return const SizedBox.shrink(); // no link found, show nothing (or an error message)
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
          height: 40, // ~2 lines, scrollable if longer
          child: SingleChildScrollView(
            child: InkWell(
              onTap: () async {
                final uri = Uri.parse(link);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Could not open link")),
                  );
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
class _ClearAllButton extends StatelessWidget {
  final AdminProvider provider;
  const _ClearAllButton({required this.provider});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        provider.removeBulkCustomerAllIndex();
        provider.totalPossibleDocCount = 0;
        provider.isEnableBulkCustomerSelection = false;
        provider.clearAllChangeScreenFilters();
      },
      child: Text("Clear All",
          style: GoogleFonts.poppins(
              color: Colors.red, fontWeight: FontWeight.w500)),
    );
  }
}

// ============================================================
// OLD LOGIC RESTORED — table row conversion + data table
// (Sales Executive / Salesman kept as separate columns, driven
// by report.addedType, exactly like the original.)
// ============================================================
List<List<String>> convertCustomerReportToRows(
    List<CustomerReportModel> reports,
    ) {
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
      // report.addedType.toLowerCase() == 'sales executive'
      //     ? report.salesexecutive
      //     : '',
      // report.addedType.toLowerCase() == 'salesman' ? report.salesman : "",
      report.customerPhone,
      report.serviceDay
          .map((day) => {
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
      report.foc.toString(),
      report.mFoc.toString(),
      report.taxCategory,
      report.customerStatus,
      report.customerId,
    ];
  }).toList();
}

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
    // "Sales Executive",
    // "Salesman",
    "Phone Number",
    "Service Day",
    "DSR Bottles",
    "Price",
    "FOC",
    "MFOC",
    'VAT Category',
    'Status',
  ];

  if (rows.isEmpty) {
    return Column(
      children: [
        const SizedBox(height: 8),
        Consumer<AdminProvider>(builder: (context, adminPro, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Tooltip(
                message: "Search customer code,id,name or Phone number",
                child: Container(
                  height: 40,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: TextFormField(
                    controller: adminPro.bulkSerachController,
                    maxLines: 1,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      hintText: "Search customer code,id,name or Phone number",
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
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
                          customerCategory:
                          adminPro.selectedCustomerCategoryFrom,
                          customerType: adminPro.selectedCustomerTypeFrom,
                          customerVatCategory:
                          adminPro.selectedVatCategoryFrom,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        }),
        const SizedBox(width: 5),
        SizedBox(
          width: double.infinity,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text('No Data Found!',
                  style: GoogleFonts.poppins(
                      color: black1111,
                      fontWeight: FontWeight.w600,
                      fontSize: 14)),
            ),
          ),
        ),
      ],
    );
  }
  return Consumer<AdminProvider>(builder: (context, adminPro, child) {
    var width = MediaQuery.of(context).size.width;
    var isAllSelected = adminPro.selectedBulkCustomerListIndex.length ==
        adminPro.customersDocCount;
    if (adminPro.isLoadingCustomers) {
      return const Center(child: SizedBox.shrink());
    }
    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            adminPro.isEnableBulkCustomerSelection
                ? InkWell(
              onTap: isAllSelected||adminPro.isSelectAllBulkCustomer
                  ? null
                  : () {
                adminPro.selectAllCustomersIdApi(
                  mFoc: adminPro.bulkFromMfocCtlr.text.trim(),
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
                  customerCategory:
                  adminPro.selectedCustomerCategoryFrom,
                  customerType: adminPro.selectedCustomerTypeFrom,
                  customerVatCategory: adminPro.selectedVatCategoryFrom,
                  section: adminPro.selectedSectionFrom
                );
              },
              child: Container(
                height: 30,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: width / 106.6),
                decoration: BoxDecoration(
                  color: isAllSelected ? blue3F9D : whiteF3F3,
                  borderRadius: BorderRadius.circular(8),
                ),
                child:adminPro.isSelectAllBulkCustomer?CircularProgressIndicator(color: isAllSelected ? Colors.white : black5454,strokeWidth: 0.5,): Text_Widget(
                  text: "Select all",
                  fontSize: width / 100,
                  fontweight: wt500,
                  color: isAllSelected ? Colors.white : black5454,
                ),
              ),
            )
                : InkWell(
              onTap: () {
                adminPro.enableSelectionBulkCustomer();
              },
              child: Container(
                height: 30,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: width / 106.6),
                decoration: BoxDecoration(
                  color: whiteF3F3,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text_Widget(
                  text: "Select",
                  fontSize: width / 100,
                  fontweight: wt500,
                  color: black5454,
                ),
              ),
            ),
            const SizedBox(width: 8),
            adminPro.selectedBulkCustomerListIndex.isNotEmpty
                ? InkWell(
              onTap: adminPro.isSelectAllBulkCustomer?null:() {
                adminPro.removeBulkCustomerAllIndex();
              },
              child: Container(
                height: 30,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: width / 106.6),
                decoration: BoxDecoration(
                  color: whiteF3F3,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text_Widget(
                  text: "Unselect all",
                  fontSize: width / 100,
                  fontweight: wt500,
                  color: black5454,
                ),
              ),
            )
                : const SizedBox.shrink(),
            const SizedBox(width: 8),
            Tooltip(
              message: "Search customer code,id,name or Phone number",
              child: Container(
                height: 40,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: TextFormField(
                  controller: adminPro.bulkSerachController,
                  maxLines: 1,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: InputDecoration(
                    hintText: "Search customer code,id,name or Phone number",
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black54,
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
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
                        customerCategory:
                        adminPro.selectedCustomerCategoryFrom,
                        customerType: adminPro.selectedCustomerTypeFrom,
                        customerVatCategory: adminPro.selectedVatCategoryFrom,
                      );
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 5),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2C3F9D),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25)),
                padding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              ),
              onPressed: () {
                adminPro.fetchInitialChangedCustomersReport(
                  queryText: adminPro.bulkSerachController.text,
                  mfoc: adminPro.bulkFromMfocCtlr.text.trim(),
                  foc: adminPro.bulkFromFocCtlr.text.trim(),
                  salesExecutiveQuery: adminPro.selectedSalesExecutive?['name'],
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
              child: const Icon(Icons.search, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: IntrinsicWidth(
              child: Table(
                border: TableBorder.symmetric(
                  inside: BorderSide(color: Colors.grey.shade300),
                ),
                defaultColumnWidth: const IntrinsicColumnWidth(),
                children: [
                  TableRow(
                    decoration: const BoxDecoration(
                      color: Color(0xffEAF2FF),
                    ),
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: SizedBox.shrink(),
                      ),
                      ...headers.map(
                            (h) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            h,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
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
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: adminPro.isEnableBulkCustomerSelection
                                ? Checkbox(
                              value: isSelected,
                              onChanged: (value) {
                                adminPro.addBulkCustomerSelectedIndex(
                                  customerId,
                                );
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2),
                              ),
                            )
                                : const SizedBox.shrink(),
                          ),
                        ),
                        ...r.take(r.length - 1).map(
                              (cell) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              cell,
                              style: GoogleFonts.poppins(fontSize: 13),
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

// ============================================================
// Pagination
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