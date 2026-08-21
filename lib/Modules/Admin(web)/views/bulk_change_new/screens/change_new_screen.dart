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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';

import '../providers/bulk_customer_change_provider.dart';
import '../widgets/bulk_change_new_widgets.dart';

class ChangeNewScreen extends StatefulWidget {
  const ChangeNewScreen({super.key});

  @override
  State<ChangeNewScreen> createState() => _ChangeNewScreenState();
}

class _ChangeNewScreenState extends State<ChangeNewScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      final newProvider =
          Provider.of<BulkCustomerChangeNewProvider>(context, listen: false);
      newProvider.initChangeScreen(adminPro);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTable() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<BulkCustomerChangeNewProvider, AdminProvider,
        AuthProviderForAdmin>(
      builder: (context, newProvider, adminPro, authPro, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          body: Stack(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(
                  children: [
                    if (newProvider.isLoadingCustomers)
                      const ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        child: LinearProgressIndicator(
                          color: Color(0xff2C3F9D),
                          backgroundColor: Color(0xFFEFF6FF),
                          minHeight: 4,
                        ),
                      ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(context),
                            sizedBoxHT16,
                            _buildFromSection(context, adminPro, newProvider),
                            sizedBoxHT20,
                            _buildToSection(
                                context, adminPro, newProvider, authPro),
                            sizedBoxHT25,
                            _buildBottomCustomersSection(
                                context, newProvider, adminPro),
                            sizedBoxHT30,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Overlay Modal for real-time updates
              BulkChangeProgressOverlay(
                progress: newProvider.progressState,
                onDismiss: () {
                  newProvider.progressState =
                      newProvider.progressState.copyWith(
                    isUpdating: false,
                    errorMessage: null,
                    successMessage: null,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 1. HEADER SECTION
  // ===========================================================================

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
          ],
        ),
      ],
    );
  }

  // ===========================================================================
  // 2. FROM SECTION (FILTER CRITERIA)
  // ===========================================================================

  Widget _buildFromSection(
    BuildContext context,
    AdminProvider adminPro,
    BulkCustomerChangeNewProvider newProvider,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.filter_alt_outlined,
                        size: 18, color: Color(0xff2C3F9D)),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "FROM — Source Filter Criteria",
                    style: GoogleFonts.poppins(
                      color: black1111,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Text(
                      "* Region Required",
                      style: GoogleFonts.poppins(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.w500,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: () => newProvider.clearAllFilters(adminPro),
                icon: const Icon(Icons.clear_all, size: 16, color: Colors.red),
                label: Text(
                  "Clear All",
                  style: GoogleFonts.poppins(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Color(0xFFF1F5F9), height: 24),

          // Filter Dropdowns & Fields (Wrap)
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 14,
            runSpacing: 14,
            children: [
              _regionFromField(adminPro, newProvider),
              _routeFromField(context, adminPro, newProvider),
              _locationFromField(adminPro, newProvider),
              _sectionFromField(adminPro, newProvider),
              _salesExecutiveFromField(adminPro, newProvider),
              _buildingFromField(adminPro, newProvider),
              _buildingNumberFromField(adminPro, newProvider),
              _serviceDayFromField(adminPro, newProvider),
              customTextField(
                title: "Price",
                hintText: "Enter Price",
                controller: newProvider.bulkFromPriceCtlr,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              customTextField(
                title: "FOC",
                hintText: "Enter Foc",
                controller: newProvider.bulkFromFocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              customTextField(
                title: "MFOC",
                hintText: "Enter Mfoc",
                controller: newProvider.bulkFromMfocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              _customerStatusFromField(adminPro, newProvider),
              _customerCategoryFromField(adminPro, newProvider),
              _customerTypeFromField(adminPro, newProvider),
              _vatCategoryFromField(adminPro, newProvider),
              _buildSearchButton(context, newProvider),
            ],
          ),
          if (newProvider.isLoadingCustomers) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Color(0xff2C3F9D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "Searching customer records in Firestore... Please wait",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff2C3F9D),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // --- FROM FIELD BUILDERS ---

  Widget _regionFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Region *",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Region",
        items: adminPro.regionListForRepost,
        selectedValue: newProvider.selectedFromRegion,
        onSelect: (v) => newProvider.setFromRegion(v, adminPro),
      ),
    );
  }

  Widget _routeFromField(BuildContext context, AdminProvider adminPro,
      BulkCustomerChangeNewProvider newProvider) {
    final bool enabled = newProvider.isFromRegionSelected;
    final routeList = enabled
        ? adminPro.getRoutesByRegionBulk(
            context, newProvider.selectedFromRegion)
        : <String>[];

    return _field(
      "Route",
      child: Opacity(
        opacity: enabled ? 1.0 : 0.5,
        child: IgnorePointer(
          ignoring: !enabled,
          child: CustomPopupDropdown(
            isSearchable: true,
            width: 200,
            innerWidth: 133,
            title: "Route",
            items: routeList,
            selectedValue: newProvider.selectedFromRoute,
            onSelect: (v) => newProvider.selectValue('routeFrom', v, adminPro),
          ),
        ),
      ),
    );
  }

  Widget _locationFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    final locList =
        adminPro.locationDetailsList.map((loc) => loc.locationName).toList();
    return _field(
      "Location",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Location",
        items: locList,
        selectedValue: newProvider.selectedFromLocation,
        onSelect: (v) => newProvider.selectValue('locationFrom', v, adminPro),
      ),
    );
  }

  Widget _sectionFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Section",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Section",
        items: const ['Section A', 'Section B'],
        selectedValue: newProvider.selectedFromSection,
        onSelect: (v) => newProvider.selectValue('sectionFrom', v, adminPro),
      ),
    );
  }

  Widget _salesExecutiveFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Added By",
      child: CustomPopupDropdown2(
        isSearchable: true,
        title: "Added By",
        width: 260,
        innerWidth: 240,
        selectedValue: newProvider.selectedFromSalesExecutiveMap,
        items: adminPro.salesExecutives,
        onSelect: (value) => newProvider.setFromSalesExecutive(value),
      ),
    );
  }

  Widget _buildingFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Building Name",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 260,
        innerWidth: 240,
        title: "Building Name",
        items: newProvider.getBuildingDropdownList(adminPro, isTo: false),
        selectedValue: newProvider.selectedFromBuilding,
        onSelect: (v) => newProvider.selectValue('buildingFrom', v, adminPro),
      ),
    );
  }

  Widget _buildingNumberFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Building Number",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Building Number",
        items: adminPro.buildingNumberList,
        selectedValue: newProvider.selectedFromBuildingNumber,
        onSelect: (v) =>
            newProvider.selectValue('buildingNumberFrom', v, adminPro),
      ),
    );
  }

  Widget _serviceDayFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Service Day",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 133,
        title: "Service Day",
        items: adminPro.serviceDays,
        selectedValue: newProvider.selectedFromServiceDay,
        onSelect: (v) => newProvider.selectValue('serviceDayFrom', v, adminPro),
      ),
    );
  }

  Widget _customerStatusFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Status",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 133,
        title: "Customer Status",
        items: const ['ACTIVE', 'INACTIVE', 'PENDING', 'VACATION', 'CANCEL'],
        selectedValue: newProvider.selectedFromStatus,
        onSelect: (v) =>
            newProvider.selectValue('fromCustomerStatus', v, adminPro),
      ),
    );
  }

  Widget _customerCategoryFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Category",
      child: CustomPopupDropdown(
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
        selectedValue: newProvider.selectedFromCategory,
        onSelect: (v) =>
            newProvider.selectValue('fromCustomerCategory', v, adminPro),
      ),
    );
  }

  Widget _customerTypeFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Type",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 200,
        title: "Customer Type",
        items: const [
          'One Time Customer',
          'Pet Bottle Customer',
          'Credit Customer',
        ],
        selectedValue: newProvider.selectedFromCustomerType,
        onSelect: (v) =>
            newProvider.selectValue('fromCustomerType', v, adminPro),
      ),
    );
  }

  Widget _vatCategoryFromField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "VAT Category",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 133,
        title: "VAT Category",
        items: const ['INCLUDING', 'EXCLUDING'],
        selectedValue: newProvider.selectedFromVatCategory,
        onSelect: (v) =>
            newProvider.selectValue('fromVatCategory', v, adminPro),
      ),
    );
  }

  Widget _buildSearchButton(
      BuildContext context, BulkCustomerChangeNewProvider newProvider) {
    final bool isLoading = newProvider.isLoadingCustomers;

    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: (newProvider.canSearch && !isLoading)
            ? const Color(0xff2C3F9D)
            : (isLoading ? const Color(0xFF1E293B) : Colors.grey.shade400),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        elevation: 0,
      ),
      onPressed: (newProvider.canSearch && !isLoading)
          ? () {
              newProvider.performSearch(context, page: 0, isNewSearch: true);
              _scrollToTable();
            }
          : () {
              if (isLoading) return;
              if (!newProvider.isFromRegionSelected) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please select a Region first."),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
      icon: isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : const Icon(Icons.search, size: 18, color: Colors.white),
      label: Text(
        isLoading ? "Searching Database..." : "Search Customers",
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }

  // ===========================================================================
  // 3. TO SECTION (TARGET UPDATE VALUES)
  // ===========================================================================

  Widget _buildToSection(
    BuildContext context,
    AdminProvider adminPro,
    BulkCustomerChangeNewProvider newProvider,
    AuthProviderForAdmin authPro,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title Bar
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F3FF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.edit_note_rounded,
                    size: 18, color: Color(0xff2C3F9D)),
              ),
              const SizedBox(width: 10),
              Text(
                "TO — Target Update Values",
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: Text(
                  "Only modified fields will be applied",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF475569),
                    fontWeight: FontWeight.w500,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Color(0xFFF1F5F9), height: 24),

          // Target Fields (Wrap)
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              _regionToField(newProvider),
              _routeToField(context, adminPro, newProvider),
              _locationToField(adminPro, newProvider),
              _sectionToField(adminPro, newProvider),
              _salesExecutiveToField(adminPro, newProvider),
              _buildingToField(adminPro, newProvider),
              _buildingNumberToField(adminPro, newProvider),
              _serviceDayToField(adminPro, newProvider),
              customTextField(
                title: "Price",
                hintText: "Enter Price",
                controller: newProvider.bulkToPriceCtlr,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                ],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
              customTextField(
                title: "FOC",
                hintText: "Enter Foc",
                controller: newProvider.bulkToFocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              customTextField(
                title: "MFOC",
                hintText: "Enter Mfoc",
                controller: newProvider.bulkToMfocCtlr,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              _customerStatusToField(adminPro, newProvider),
              _customerCategoryToField(adminPro, newProvider),
              _customerTypeToField(adminPro, newProvider),
              _vatCategoryToField(adminPro, newProvider),
            ],
          ),
          const SizedBox(height: 18),

          // Action Summary & Change Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.info_outline,
                      size: 16, color: Color(0xFF64748B)),
                  const SizedBox(width: 6),
                  Text(
                    "Select at least 1 customer and at least 1 changed field to apply updates.",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              _buildChangeButton(context, newProvider, authPro),
            ],
          ),
        ],
      ),
    );
  }

  // --- TO FIELD BUILDERS ---

  Widget _regionToField(BulkCustomerChangeNewProvider newProvider) {
    final bool isRegionSelected = newProvider.isFromRegionSelected;

    return _field(
      "Region (Locked)",
      child: Container(
        height: 40,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteF5F5,
          border: Border.all(color: grey9B9B),
        ),
        child: Row(
          children: [
            const Icon(Icons.lock_outline, size: 14, color: Colors.grey),
            const SizedBox(width: 6),
            Text(
              isRegionSelected
                  ? newProvider.selectedFromRegion
                  : 'Fixed to FROM Region',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isRegionSelected ? Colors.black : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _routeToField(BuildContext context, AdminProvider adminPro,
      BulkCustomerChangeNewProvider newProvider) {
    final routeList =
        adminPro.getRoutesByRegion(context, newProvider.selectedFromRegion);
    return _field(
      "Route",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Route",
        items: routeList,
        selectedValue: newProvider.selectedToRoute,
        onSelect: (v) => newProvider.selectValue('routeTo', v, adminPro),
      ),
    );
  }

  Widget _locationToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    final bool useTo =
        newProvider.isActualSelection(newProvider.selectedToRoute, 'Route') &&
            adminPro.locationDetailsListTo.isNotEmpty;
    final locList = (useTo
            ? adminPro.locationDetailsListTo
            : adminPro.locationDetailsList)
        .map((loc) => loc.locationName)
        .where((name) => name.isNotEmpty)
        .toList();
    return _field(
      "Location",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Location",
        items: locList,
        selectedValue: newProvider.selectedToLocation,
        onSelect: (v) => newProvider.selectValue('locationTo', v, adminPro),
      ),
    );
  }

  Widget _sectionToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Section",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Section",
        items: const ['Section A', 'Section B'],
        selectedValue: newProvider.selectedToSection,
        onSelect: (v) => newProvider.selectValue('sectionTo', v, adminPro),
      ),
    );
  }

  Widget _salesExecutiveToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    final bool useTo =
        newProvider.isActualSelection(newProvider.selectedToRoute, 'Route') &&
            adminPro.salesExecutivesTo.isNotEmpty;
    final staffItems =
        useTo ? adminPro.salesExecutivesTo : adminPro.salesExecutives;
    return _field(
      "Added By",
      child: CustomPopupDropdown2(
        isSearchable: true,
        title: "Added By",
        width: 260,
        innerWidth: 240,
        selectedValue: newProvider.selectedToSalesExecutiveMap,
        items: staffItems,
        onSelect: (value) => newProvider.setToSalesExecutive(value),
      ),
    );
  }

  Widget _buildingToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Building Name",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 260,
        innerWidth: 240,
        title: "Building Name",
        items: newProvider.getBuildingDropdownList(adminPro, isTo: true),
        selectedValue: newProvider.selectedToBuilding,
        onSelect: (v) => newProvider.selectValue('buildingTo', v, adminPro),
      ),
    );
  }

  Widget _buildingNumberToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    final bool useTo =
        newProvider.isActualSelection(newProvider.selectedToRoute, 'Route') &&
            adminPro.buildingNumberListTo.isNotEmpty;
    final numberList =
        useTo ? adminPro.buildingNumberListTo : adminPro.buildingNumberList;
    return _field(
      "Building Number",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Building Number",
        items: numberList,
        selectedValue: newProvider.selectedToBuildingNumber,
        onSelect: (v) =>
            newProvider.selectValue('buildingNumberTo', v, adminPro),
      ),
    );
  }

  Widget _serviceDayToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Service Day",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 200,
        innerWidth: 133,
        title: "Service Day",
        items: adminPro.serviceDays,
        selectedValue: newProvider.selectedToServiceDay,
        onSelect: (v) => newProvider.selectValue('serviceDayTo', v, adminPro),
      ),
    );
  }

  Widget _customerStatusToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Status",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 133,
        title: "Customer Status",
        items: const ['ACTIVE', 'INACTIVE', 'PENDING', 'VACATION', 'CANCEL'],
        selectedValue: newProvider.selectedToStatus,
        onSelect: (v) =>
            newProvider.selectValue('toCustomerStatus', v, adminPro),
      ),
    );
  }

  Widget _customerCategoryToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Category",
      child: CustomPopupDropdown(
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
        selectedValue: newProvider.selectedToCategory,
        onSelect: (v) =>
            newProvider.selectValue('toCustomerCategory', v, adminPro),
      ),
    );
  }

  Widget _customerTypeToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "Customer Type",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 133,
        title: "Customer Type",
        items: const [
          'One Time Customer',
          'Pet Bottle Customer',
          'Credit Customer',
        ],
        selectedValue: newProvider.selectedToCustomerType,
        onSelect: (v) => newProvider.selectValue('toCustomerType', v, adminPro),
      ),
    );
  }

  Widget _vatCategoryToField(
      AdminProvider adminPro, BulkCustomerChangeNewProvider newProvider) {
    return _field(
      "VAT Category",
      child: CustomPopupDropdown(
        isSearchable: true,
        width: 210,
        innerWidth: 200,
        title: "VAT Category",
        items: const ['INCLUDING', 'EXCLUDING'],
        selectedValue: newProvider.selectedToVatCategory,
        onSelect: (v) => newProvider.selectValue('toVatCategory', v, adminPro),
      ),
    );
  }

  // --- CHANGE ACTION BUTTON ---

  Widget _buildChangeButton(
    BuildContext context,
    BulkCustomerChangeNewProvider newProvider,
    AuthProviderForAdmin authPro,
  ) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: newProvider.isChangeButtonEnabled
            ? const Color(0xff2C3F9D)
            : Colors.grey.shade300,
        foregroundColor: Colors.white,
        disabledBackgroundColor: Colors.grey.shade300,
        disabledForegroundColor: Colors.grey.shade500,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        elevation: newProvider.isChangeButtonEnabled ? 2 : 0,
      ),
      onPressed: newProvider.isChangeButtonEnabled
          ? () async {
              showConfirmationDialog(
                context: context,
                title: "Confirm Bulk Customer Change",
                message:
                    "Are you sure you want to change data for ${newProvider.selectedCustomerIds.length} selected customer? This action will update their records in the system.",
                confirmText: "Change",
                confirmColor: const Color(0xff2C3F9D),
                onConfirm: () async {
                  final success = await newProvider.applyBulkChange(
                    addedByName: "Admin",
                    addedByPhone: authPro.mobileNumber,
                    context: context,
                  );
                  if (success && context.mounted) {
                    Navigator.pop(context);
                  }
                },
              );
            }
          : null,
      icon: newProvider.progressState.isUpdating
          ? const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : const Icon(Icons.sync_alt_rounded, size: 18),
      label: Text(
        "Apply Changes",
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }

  // ===========================================================================
  // 4. SEARCHED CUSTOMERS DATA TABLE & PAGINATION SECTION
  // ===========================================================================

  Widget _buildBottomCustomersSection(
    BuildContext context,
    BulkCustomerChangeNewProvider newProvider,
    AdminProvider adminPro,
  ) {
    final reports = newProvider.searchResultsList;
    final bool isLoading = newProvider.isLoadingCustomers;

    if (isLoading && reports.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        padding: const EdgeInsets.all(48),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: Color(0xff2C3F9D)),
              SizedBox(height: 16),
              Text("Searching customers..."),
            ],
          ),
        ),
      );
    }

    final rows =
        _convertCustomerReportToRows(reports, newProvider.currentPageIndex);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search input & Select All header toolbar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: newProvider.bulkSearchController,
                    builder: (context, value, child) {
                      return Container(
                        height: 40,
                        width: 320,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                        ),
                        child: TextFormField(
                          controller: newProvider.bulkSearchController,
                          maxLines: 1,
                          style: GoogleFonts.poppins(
                              fontSize: 13, color: Colors.black),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search,
                                size: 18, color: Colors.grey),
                            suffixIcon: value.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear,
                                        size: 16, color: Colors.grey),
                                    onPressed: () {
                                      newProvider.bulkSearchController.clear();
                                      newProvider.performSearch(context,
                                          page: 0, isNewSearch: true);
                                    },
                                  )
                                : null,
                            hintText: "Search customer code, id, name, phone",
                            hintStyle: GoogleFonts.poppins(
                                fontSize: 13, color: Colors.black54),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                          ),
                          onFieldSubmitted: (_) => (newProvider.canSearch && !isLoading)
                              ? newProvider.performSearch(
                                  context,
                                  page: 0,
                                  isNewSearch: true)
                              : null,
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: (newProvider.canSearch && !isLoading)
                        ? () => newProvider.performSearch(context,
                            page: 0, isNewSearch: true)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2C3F9D),
                      disabledBackgroundColor: Colors.grey.shade400,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: (isLoading && reports.isNotEmpty)
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.search, size: 16, color: Colors.white),
                    label: Text(
                      (isLoading && reports.isNotEmpty)
                          ? "Searching..."
                          : "Search",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              if (reports.isNotEmpty)
                Row(
                  children: [
                    Checkbox(
                      value: newProvider.isSelectAllChecked,
                      onChanged: (newProvider.isSelectingAll || isLoading)
                          ? null
                          : (val) => newProvider.toggleSelectAll(val, context),
                    ),
                    if (newProvider.isSelectingAll) ...[
                      const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xff2C3F9D),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      newProvider.isSelectingAll
                          ? "Selecting all customers..."
                          : "Select All (${newProvider.selectedCustomerIds.length} Selected | Total: ${adminPro.customersDocCount})",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Data Table & Pagination
          if (rows.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              alignment: Alignment.center,
              child: Text(
                'No Customers Found. Use the search criteria above to search for customers.',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            )
          else
            Stack(
              children: [
                Column(
                  children: [
                    Opacity(
                      opacity: isLoading ? 0.5 : 1.0,
                      child: _buildDataTable(context, reports, rows, newProvider),
                    ),
                    const SizedBox(height: 16),
                    _buildPagination(context, newProvider, adminPro),
                  ],
                ),
                if (isLoading)
                  Positioned.fill(
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.35),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xff2C3F9D),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildDataTable(
    BuildContext context,
    List<CustomerReportModel> reports,
    List<List<String>> rows,
    BulkCustomerChangeNewProvider newProvider,
  ) {
    final headers = [
      "Select",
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

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(const Color(0xFFF1F5F9)),
          columnSpacing: 16,
          headingRowHeight: 44,
          dataRowMinHeight: 42,
          dataRowMaxHeight: 46,
          columns: headers.asMap().entries.map((entry) {
            final index = entry.key;
            final headerText = entry.value;
            if (index == 0) {
              return DataColumn(
                label: Row(
                  children: [
                    Checkbox(
                      value: newProvider.isSelectAllChecked,
                      onChanged: (v) => newProvider.toggleSelectAll(v, context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      headerText,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: const Color(0xFF334155),
                      ),
                    ),
                  ],
                ),
              );
            }
            return DataColumn(
              label: Text(
                headerText,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: const Color(0xFF334155),
                ),
              ),
            );
          }).toList(),
          rows: List.generate(rows.length, (index) {
            final customer = reports[index];
            final rowData = rows[index];
            final isSelected =
                newProvider.selectedCustomerIds.contains(customer.customerId);

            return DataRow(
              selected: isSelected,
              color: WidgetStateProperty.resolveWith((states) {
                if (isSelected) return const Color(0xFFEFF6FF);
                if (index.isOdd) return const Color(0xFFF8FAFC);
                return Colors.white;
              }),
              // NOTE: onSelectChanged is omitted so clicking customer details does NOT select/deselect the row.
              cells: [
                DataCell(
                  Checkbox(
                    value: isSelected,
                    onChanged: (_) =>
                        newProvider.toggleCustomerSelection(customer),
                  ),
                ),
                ...rowData.map((cellText) => DataCell(
                      Text(
                        cellText,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    )),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildPagination(
    BuildContext context,
    BulkCustomerChangeNewProvider newProvider,
    AdminProvider adminPro,
  ) {
    if (newProvider.searchResultsList.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: FirestorePaginationWidget(
          totalDocCount: adminPro.customersDocCount,
          pageSize:
              adminPro.customersPageSize > 0 ? adminPro.customersPageSize : 100,
          currentPageIndex: newProvider.currentPageIndex,
          isLoading: newProvider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            newProvider.performSearch(context, page: pageIndex);
          },
          onPreviousPage: () {
            if (newProvider.currentPageIndex > 0) {
              newProvider.performSearch(context,
                  page: newProvider.currentPageIndex - 1);
            }
          },
          onNextPage: (callType) {
            newProvider.performSearch(context,
                page: newProvider.currentPageIndex + 1);
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        ),
      ),
    );
  }

  // ===========================================================================
  // 5. HELPER METHODS & UTILITIES
  // ===========================================================================

  List<List<String>> _convertCustomerReportToRows(
    List<CustomerReportModel> reports,
    int currentPageIndex,
  ) {
    return reports.asMap().entries.map((entry) {
      final index = entry.key;
      final report = entry.value;
      final slNo = (index + 1) + (currentPageIndex * 100);

      String customerType = report.petBottleCustomer == 'YES'
          ? 'Pet Bottle Customer'
          : report.oneTimeCustomer == 'YES'
              ? 'One Time Customer'
              : report.creditCustomer == 'YES'
                  ? 'Credit Customer'
                  : '';
      return [
        slNo.toString(),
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
        report.foc.toString(),
        report.mFoc.toString(),
        report.taxCategory,
        report.customerStatus,
      ];
    }).toList();
  }

  Widget _field(String title, {required Widget child}) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: grey5454,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          child,
        ],
      ),
    );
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
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.help_outline_rounded,
                    color: Color(0xff2C3F9D), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF475569),
            ),
          ),
          actionsPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          actions: [
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                side: const BorderSide(color: Color(0xFFCBD5E1)),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancel",
                style: GoogleFonts.poppins(
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: confirmColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              ),
              onPressed: () {
                Navigator.pop(context);
                onConfirm();
              },
              child: Text(
                confirmText,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
