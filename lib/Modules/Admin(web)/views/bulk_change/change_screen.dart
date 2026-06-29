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

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../models/adminModels.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';

class ChangeScreen extends StatelessWidget {
  ChangeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<AdminProvider>(builder: (context4, provider, _) {
        return Padding(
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
                              onTap: () {
                                back(context);
                              },
                              child: const Icon(Icons.arrow_back)),
                          sizedBoxWT8,
                          Text(
                            "Change",
                            style: GoogleFonts.poppins(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                                color: black1111),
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
                          field("Region",
                              child: CustomPopupDropdown(
                                isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Region",
                                  items: provider.regionListForRepost,
                                  selectedValue:
                                      provider.selectedRegionForCustomerReport,
                                  onSelect: (v) {
                                    provider.onRegionChanged(v);
                                  })),
                          field("Route",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Route",
                                  items: provider.getRoutesByRegion(context,
                                      provider.selectedRegionForCustomerReport),
                                  selectedValue:
                                      provider.selectedRouteNoForReport,
                                  onSelect: (v) =>
                                      provider.selectValue('routeFrom', v))),
                          field("Location",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Location",
                                  items: provider.locationDetailsList
                                      .map((loc) => loc.locationName)
                                      .toList(),
                                  selectedValue: provider.selectedLocationFrom,
                                  onSelect: (v) =>
                                      provider.selectValue('locationFrom', v))),
                          field(
                            "Sales Executive",
                            child: Consumer<AdminProvider>(
                              builder: (context, provider, child) {
                                return CustomPopupDropdown2(
                                  isSearchable:true,
                                  title: "Sales Executive",
                                  width: 260,
                                  innerWidth: 240,
                                  selectedValue:
                                      provider.selectedSalesExecutive,
                                  items: provider.salesExecutives,
                                  onSelect: (value) {
                                    final id = value['id'] ?? '';
                                    final name = value['name'] ?? '';
                                    provider.setSelectedSalesExecutive(
                                        id, name);
                                  },
                                );
                              },
                            ),
                          ),
                          field(
                            "Salesman",
                            child: Consumer<AdminProvider>(
                              builder: (context, provider, child) {
                                return CustomPopupDropdown2(
                                  isSearchable:true,
                                  title: "Salesman",
                                  width: 260,
                                  innerWidth: 240,
                                  selectedValue: provider.selectedSalesMans,
                                  items: provider.salesMan,
                                  onSelect: (value) {
                                    provider.setSelectedSalesMan(
                                      value,
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          field(
                            "Building Name",
                            child: CustomPopupDropdown(
                              isSearchable: true,
                              width: 200,
                              innerWidth: 133,
                              title: "Building Name",
                              items: provider.buildingList,
                              selectedValue: provider.selectedBuildingFrom,
                              onSelect: (v) =>
                                  provider.selectValue('buildingFrom', v),
                            ),
                          ),
                          field(
                            "Building Number",
                            child: CustomPopupDropdown(
                              isSearchable: true,
                              width: 200,
                              innerWidth: 133,
                              title: "Building Number",
                              items: provider.buildingNumberList,
                              selectedValue: provider.selectedBuildingNumberFrom,
                              onSelect: (v) =>
                                  provider.selectValue('buildingNumberFrom', v),
                            ),
                          ),
                          field("Service Day",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "Service Day",
                                  items: provider.serviceDays,
                                  selectedValue:
                                      provider.selectedServiceDayFrom,
                                  onSelect: (v) => provider.selectValue(
                                      'serviceDayFrom', v))),
                          customTextField(
                            title: "Price",
                            hintText: "Enter Price",
                            controller: provider.bulkFromPriceCtlr,
                            inputFormatters:  [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          ),
                          customTextField(
                            title: "FOC",
                            hintText: "Enter Foc",
                            controller: provider.bulkFromFocCtlr,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                          customTextField(
                            title: "MFOC",
                            hintText: "Enter Mfoc",
                            controller: provider.bulkFromMfocCtlr,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                          field("Customer Status",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "Status",
                                  items: const ['ACTIVE','INACTIVE','PENDING','VACATION','CANCEL'],
                                  selectedValue:
                                  provider.selectedCustomerStatusFrom,
                                  onSelect: (v) => provider.selectValue(
                                      'fromCustomerStatus', v))),
                          field("Customer Category",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 200,
                                  title: "Customer Category",
                                  items: const [
                                    'Residence Customer',
                                    'Watchman',
                                    'Shop',
                                    'Corporate Customer',],
                                  selectedValue:
                                  provider.selectedCustomerCategoryFrom,
                                  onSelect: (v) => provider.selectValue(
                                      'fromCustomerCategory', v))),
                          field("Customer Type",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 200,
                                  title: "Customer Type",
                                  items: const [
                                    'One Time Customer',
                                    'Pet Bottle Customer',
                                    'Credit Customer'],
                                  selectedValue:
                                  provider.selectedCustomerTypeFrom,
                                  onSelect: (v) => provider.selectValue(
                                      'fromCustomerType', v))),
                          field("VAT Category",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "VAT Category",
                                  items: const ['INCLUDING','EXCLUDING'],
                                  selectedValue:
                                  provider.selectedVatCategoryFrom,
                                  onSelect: (v) => provider.selectValue(
                                      'fromVatCategory', v))),
                          // 🔹 Search & Button
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff2C3F9D),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                            ),
                            onPressed: () {
                              provider.removeBulkCustomerAllIndex();
                              provider.totalPossibleDocCount=0;
                              provider.isEnableBulkCustomerSelection=false;
                              provider.bulkSerachController.clear();
                              provider.fetchInitialChangedCustomersReport(
                                mfoc:provider.bulkFromMfocCtlr.text.trim(),
                                foc:provider.bulkFromFocCtlr.text.trim(),
                                salesExecutiveQuery:
                                    provider.selectedSalesExecutive?['name'],
                                salesManQuery:
                                    provider.selectedSalesMans?['name'],
                                regionQuery:
                                    provider.selectedRegionForCustomerReport,
                                serviceDayQuery:
                                    provider.selectedServiceDayFrom,
                                routeNumber: provider.selectedRouteNoForReport,
                                building: provider.selectedBuildingFrom,
                                buildingNumber: provider.selectedBuildingNumberFrom,
                                location: provider.selectedLocationFrom,
                                customerPrice:provider.bulkFromPriceCtlr.text.trim(),
                                customerStatus: provider.selectedCustomerStatusFrom,
                                customerCategory: provider.selectedCustomerCategoryFrom,
                                customerType: provider.selectedCustomerTypeFrom,
                                customerVatCategory: provider.selectedVatCategoryFrom,
                              );
                            },
                            icon: const Icon(Icons.search, color: Colors.white),
                            label: Text("Search",
                                style:
                                    GoogleFonts.poppins(color: Colors.white)),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            onPressed: () {
                              provider.removeBulkCustomerAllIndex();
                              provider.totalPossibleDocCount=0;
                              provider.isEnableBulkCustomerSelection=false;
                              provider.refreshChangeScreenFilters();
                            },
                            icon: const Icon(Icons.refresh),
                          ),
                          TextButton(
                            onPressed: () {
                              provider.removeBulkCustomerAllIndex();
                              provider.totalPossibleDocCount=0;
                              provider.isEnableBulkCustomerSelection=false;
                              provider.clearAllChangeScreenFilters();
                            },
                            child: Text("Clear All",
                                style: GoogleFonts.poppins(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // 🔹 TO SECTION
                      Text("To",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600, fontSize: 16)),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 15,
                        runSpacing: 15,
                        children: [
                          field("Region",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Region",
                                  items: provider.regionListForRepost,
                                  selectedValue: provider.selectedRegionTo,
                                  onSelect: (v) {
                                    provider.selectValue('regionTo', v);
                                  })),
                          field("Route",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Route",
                                  items: provider.getRoutesByRegion(
                                      context, provider.selectedRegionTo),
                                  selectedValue: provider.selectedRouteTo,
                                  onSelect: (v) =>
                                      provider.selectValue('routeTo', v))),
                          field("Location",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Location",
                                  items: provider.locationDetailsListTo
                                      .map((loc) => loc.locationName)
                                      .toList(),
                                  selectedValue: provider.selectedLocationTo,
                                  onSelect: (v) =>
                                      provider.selectValue('locationTo', v))),
                          field(
                            "Sales Executive",
                            child: CustomPopupDropdown2(
                              isSearchable:true,
                              title: "Sales Executive",
                              width: 260,
                              innerWidth: 240,
                              selectedValue: provider.selectedSalesExecutiveTo,
                              items: provider.salesExecutivesTo,
                              onSelect: (value) {
                                final id = value['id'] ?? '';
                                final name = value['name'] ?? '';
                                provider.setSelectedSalesExecutiveTo(id, name);
                              },
                            ),
                          ),
                          field(
                            "Salesman",
                            child: CustomPopupDropdown2(
                              isSearchable:true,
                              title: "Salesman",
                              width: 260,
                              innerWidth: 240,
                              selectedValue: provider.selectedSalesMansTo,
                              items: provider.salesManTo,
                              onSelect: (value) {
                                provider.setSelectedSalesManTo(
                                  value,
                                );
                              },
                            ),
                          ),
                          field(
                            "Building Name",
                            child: CustomPopupDropdown(
                              isSearchable: true,
                              width: 200,
                              innerWidth: 133,
                              title: "Building Name",
                              items: provider.buildingListTo,
                              selectedValue: provider.selectedBuildingTo,
                              onSelect: (v) =>
                                  provider.selectValue('buildingTo', v),
                            ),
                          ),
                          field(
                            "Building Number",
                            child: CustomPopupDropdown(
                              isSearchable: true,
                              width: 200,
                              innerWidth: 133,
                              title: "Building Number",
                              items: provider.buildingNumberListTo,
                              selectedValue: provider.selectedBuildingNumberTo,
                              onSelect: (v) =>
                                  provider.selectValue('buildingNumberTo', v),
                            ),
                          ),
                          field("Service Day",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 200,
                                  innerWidth: 133,
                                  title: "Service Day",
                                  items: provider.serviceDays,
                                  selectedValue: provider.selectedServiceDayTo,
                                  onSelect: (v) =>
                                      provider.selectValue('serviceDayTo', v))),
                          customTextField(
                            title: "Price",
                            hintText: "Enter Price",
                            controller: provider.bulkToPriceCtlr,
                            inputFormatters:  [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*'),
                              ),
                            ],
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          ),
                          customTextField(
                            title: "FOC",
                            hintText: "Enter Foc",
                            controller: provider.bulkToFocCtlr,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                          customTextField(
                            title: "MFOC",
                            hintText: "Enter Mfoc",
                            controller: provider.bulkToMfocCtlr,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                          field("Customer Status",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "Status",
                                  items: const ['ACTIVE','INACTIVE','PENDING','VACATION','CANCEL'],
                                  selectedValue:
                                  provider.selectedCustomerStatusTo,
                                  onSelect: (v) => provider.selectValue(
                                      'toCustomerStatus', v))),
                          field("Customer Category",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "Customer Category",
                                  items: const [
                                    'Residence Customer',
                                    'Watchman',
                                    'Shop',
                                    'Corporate Customer'],
                                  selectedValue:
                                  provider.selectedCustomerCategoryTo,
                                  onSelect: (v) => provider.selectValue(
                                      'toCustomerCategory', v))),
                          field("Customer Type",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 133,
                                  title: "Customer Type",
                                  items: const [
                                    'One Time Customer',
                                    'Pet Bottle Customer',
                                    'Credit Customer'],
                                  selectedValue:
                                  provider.selectedCustomerTypeTo,
                                  onSelect: (v) => provider.selectValue(
                                      'toCustomerType', v))),
                          field("VAT Category",
                              child: CustomPopupDropdown(
                                  isSearchable: true,
                                  width: 210,
                                  innerWidth: 200,
                                  title: "VAT Category",
                                  items: const ['INCLUDING','EXCLUDING'],
                                  selectedValue:
                                  provider.selectedVatCategoryTo,
                                  onSelect: (v) => provider.selectValue(
                                      'toVatCategory', v))),
                        ],
                      ),
                      const SizedBox(height: 20),

                      const SizedBox(height: 20),
                      if (
                      (provider.isEnableBulkCustomerSelection &&
                          provider.selectedBulkCustomerListIndex.isNotEmpty) &&
                          (((provider.selectedRegionForCustomerReport.isNotEmpty &&
                              provider.selectedRegionForCustomerReport != 'Region')) ||
                              provider.bulkFromPriceCtlr.text.trim().isNotEmpty ||
                              provider.bulkFromFocCtlr.text.trim().isNotEmpty ||
                              provider.bulkFromMfocCtlr.text.trim().isNotEmpty ||
                              provider.selectedCustomerStatusFrom.isNotEmpty ||
                              provider.selectedRouteNoForReport.isNotEmpty ||
                              provider.selectedLocationFrom.isNotEmpty ||
                              provider.selectedSalesExecutive != null ||
                              provider.selectedSalesMans != null ||
                              provider.selectedBuildingFrom.isNotEmpty ||
                              provider.selectedBuildingNumberFrom.isNotEmpty ||
                              provider.selectedServiceDayFrom.isNotEmpty  ||
                              provider.selectedVatCategoryFrom.isNotEmpty ||
                              provider.selectedCustomerCategoryFrom.isNotEmpty||
                              provider.selectedCustomerTypeFrom.isNotEmpty
                          ) &&
                          (((provider.selectedRegionTo.isNotEmpty &&
                              provider.selectedRegionTo != 'Region')) ||
                              provider.selectedRouteTo.isNotEmpty ||
                              provider.selectedLocationTo.isNotEmpty ||
                              provider.selectedSalesExecutiveTo != null ||
                              provider.selectedSalesMansTo != null ||
                              provider.selectedBuildingTo.isNotEmpty ||
                              provider.selectedBuildingNumberTo.isNotEmpty ||
                              provider.selectedServiceDayTo.isNotEmpty  ||
                              provider.bulkToPriceCtlr.text.trim().isNotEmpty ||
                              provider.bulkToFocCtlr.text.trim().isNotEmpty ||
                              provider.bulkToMfocCtlr.text.trim().isNotEmpty ||
                              provider.selectedCustomerStatusTo.isNotEmpty ||
                              provider.selectedVatCategoryTo.isNotEmpty ||
                              provider.selectedCustomerCategoryTo.isNotEmpty||
                              provider.selectedCustomerTypeTo.isNotEmpty
                          ))
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff2C3F9D),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 12),
                            ),
                            onPressed: provider.isUpdatingBulkChange
                                ? null
                                : () async {
                              showConfirmationDialog(
                                context: context,
                                title: "Change Customer Data",
                                message: "Are you sure you want to change the customer data?",
                                confirmText: "Change",
                                confirmColor: const Color(0xff2C3F9D),
                                onConfirm: () async {
                                  final prefs = await SharedPreferences.getInstance();

                                  String? adminName = prefs.getString('adminName');
                                  await provider.changeCustomers(
                                    addedByName: adminName??"Admin",
                                    addedByPhone: '',
                                    fromRegion: provider
                                        .selectedRegionForCustomerReport,
                                    fromRoute:
                                    provider.selectedRouteNoForReport,
                                    fromLocation:
                                    provider.selectedLocationFrom,
                                    fromBuilding:
                                    provider.selectedBuildingFrom,
                                    fromBuildingNumber:
                                    provider.selectedBuildingNumberFrom,
                                    fromSalesExecutive: provider
                                        .selectedSalesExecutive?['name'],
                                    fromSalesMan:
                                    provider.selectedSalesMans?['name'],
                                    fromServiceDay:
                                    provider.selectedServiceDayFrom,
                                    fromCustomerStatus: provider.selectedCustomerStatusFrom,
                                    fromCustomerPrice:provider.bulkFromPriceCtlr.text.trim(),
                                    fromFoc:provider.bulkFromFocCtlr.text.trim(),
                                    fromMfoc:provider.bulkFromMfocCtlr.text.trim(),
                                    fromCustomerCategory: provider.selectedCustomerCategoryFrom,
                                    fromCustomerType: provider.selectedCustomerTypeFrom,
                                    fromVatCategory: provider.selectedVatCategoryFrom,
                                    toRegion: provider.selectedRegionTo,
                                    toRoute: provider.selectedRouteTo,
                                    toLocation: provider.selectedLocationTo,
                                    toBuilding: provider.selectedBuildingTo,
                                    toBuildingNumber: provider.selectedBuildingNumberTo,
                                    toSalesExecutive: provider
                                        .selectedSalesExecutiveTo?['name'],
                                    toSalesMan: provider
                                        .selectedSalesMansTo?['name'],
                                    toServiceDay:
                                    provider.selectedServiceDayTo,context: context,
                                    toCustomerPrice:provider.bulkToPriceCtlr.text.trim(),
                                    toFoc:provider.bulkToFocCtlr.text.trim(),
                                    toMfoc:provider.bulkToMfocCtlr.text.trim(),
                                    toCustomerStatus: provider.selectedCustomerStatusTo,
                                    toCustomerCategory: provider.selectedCustomerCategoryTo,
                                    toCustomerType: provider.selectedCustomerTypeTo,
                                    toVatCategory: provider.selectedVatCategoryTo,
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
                                    fontWeight: FontWeight.w600)),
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

                      // _buildDataTable( convertCustomerReportToRows(provider.filterCustomersReportList),),
                      const SizedBox(height: 30),

                    ],
                  ),
                ),
              ),

              // 🔹 Centered Pagination
              Consumer<AdminProvider>(
                builder: (context,adminPro,child) {
                  if(adminPro.isSelectAllBulkCustomer){
                    return const SizedBox.shrink();
                  }
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: PaginationCustomerWidget(),
                    ),
                  );
                }
              ),
            ],
          ),
        );
      }),
    );
  }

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

  List<List<String>> convertCustomerReportToRows(
    List<CustomerReportModel> reports,
  ) {
    return reports.map((report) {
      String customerType =
      report.petBottleCustomer == 'YES'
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
        report.floor,
        report.roomNumber,
        report.customerCategory,
        customerType,
        report.customerName,
        report.customerCode==''?report.customerId:report.customerCode,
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
        }[day] ?? day)
            .join(', '),
        report.dsrBottles.toString(),
        report.customerPrice.toString(),
        report.foc.toString(),
        report.mFoc.toString(),
        report.taxCategory,
        report.customerStatus,
        report.customerId
      ];
    }).toList();
  }

  Widget _buildDataTable(
    List<List<String>> rows,
  ) {
    final headers = [
      "SL",
      "Region",
      "Routes",
      'Building Name',
      'Number',
      'Floor',
      'Room',
      "Customer Category",
      "Customer Type",
      "Customer Name",
      "Customer ID",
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
      return SizedBox(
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
      );
    }
    return Consumer<AdminProvider>(
      builder: (context,adminPro,child) {
        var width=MediaQuery.of(context).size.width;
        var isAllSelected=adminPro.selectedBulkCustomerListIndex.length==adminPro.customersDocCount;
        if(adminPro.isLoadingCustomers){
          return const Center(child: SizedBox.shrink());
        }
        return Column(
          children: [
            const SizedBox(height: 8,),
             Row(
                      children: [
                        adminPro.isEnableBulkCustomerSelection?InkWell(
                            onTap:isAllSelected?null: () {
                             adminPro.selectAllBulkCustomerIndex();
                            },
                            child: Container(
                              height: 30,
                              alignment: Alignment.center,
                              // width: width / 9.14,
                              padding: EdgeInsets.symmetric(
                                horizontal: width / 106.6,
                              ),
                              decoration: BoxDecoration(
                                color:isAllSelected?blue3F9D: whiteF3F3,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text_Widget(
                                text: "Select all",
                                fontSize: width / 100,
                                fontweight: wt500,
                                color:isAllSelected?Colors.white: black5454,
                              ),
                            )):InkWell(
                            onTap: () {
                             adminPro.enableSelectionBulkCustomer();
                            },
                            child: Container(
                              height: 30,
                              alignment: Alignment.center,
                              // width: width / 9.14,
                              padding: EdgeInsets.symmetric(
                                horizontal: width / 106.6,
                              ),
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
                            )),
                        const SizedBox(width: 8,),
                        adminPro.selectedBulkCustomerListIndex.isNotEmpty? InkWell(
                            onTap:() {
                              adminPro.removeBulkCustomerAllIndex();
                            },
                            child: Container(
                              height: 30,
                              alignment: Alignment.center,
                              // width: width / 9.14,
                              padding: EdgeInsets.symmetric(
                                horizontal: width / 106.6,
                              ),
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
                            )):const SizedBox.shrink(),
                        const SizedBox(width: 8,),
                        Tooltip(
                          message:"Search customer code,id,name or Phone number",
                          child:
                          Container(
                            height: 40,
                            width:300,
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
                                hintText:"Search customer code,id,name or Phone number",
                                hintStyle: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w400,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical:10
                                ),
                              ),
                              onChanged: (v){
                                if(v==''){
                                    adminPro.fetchInitialChangedCustomersReport(
                                      mfoc:adminPro.bulkFromMfocCtlr.text.trim(),
                                      foc:adminPro.bulkFromFocCtlr.text.trim(),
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
                                      buildingNumber: adminPro.selectedBuildingNumberFrom,
                                      location: adminPro.selectedLocationFrom,
                                      customerPrice:adminPro.bulkFromPriceCtlr.text.trim(),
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
                        const SizedBox(width: 5,),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff2C3F9D),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 15),
                          ),
                          onPressed: () {
                            adminPro.fetchInitialChangedCustomersReport(
                              queryText: adminPro.bulkSerachController.text,
                              mfoc:adminPro.bulkFromMfocCtlr.text.trim(),
                              foc:adminPro.bulkFromFocCtlr.text.trim(),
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
                              buildingNumber: adminPro.selectedBuildingNumberFrom,
                              location: adminPro.selectedLocationFrom,
                              customerPrice:adminPro.bulkFromPriceCtlr.text.trim(),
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
            const SizedBox(height: 8,),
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
                    // columnWidths: const {
                    //   0: FixedColumnWidth(50), // checkbox column
                    //   1: FixedColumnWidth(50),
                    // },
                    defaultColumnWidth: const IntrinsicColumnWidth(),
                    children: [
                  
                      // HEADER
                      TableRow(
                        decoration: const BoxDecoration(
                          color: Color(0xffEAF2FF),
                        ),
                        children: [
                  
                          // FIRST COLUMN HEADER
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: SizedBox.shrink(),
                          ),
                  
                          // OTHER HEADERS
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
                  
                      // ROWS
                      ...rows.asMap().entries.map((entry) {

                        int index = entry.key;
                        List<String> r = entry.value;
                        final customerId = r.last;
                        var isSelected=adminPro.selectedBulkCustomerListIndex.contains(customerId);
                  
                        return TableRow(
                          children: [
                  
                            // CHECKBOX COLUMN
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child:adminPro.isEnableBulkCustomerSelection
                                        ? Checkbox(
                                      value: isSelected,
                                      onChanged: (value) {
                                        adminPro.addBulkCustomerSelectedIndex(
                                          customerId,
                                        );
                                      },
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(2),
                                      ),
                                    )
                                        : const SizedBox.shrink()
                              ),
                            ),
                  
                            // OTHER CELLS
                            ...r
                                .take(r.length - 1)
                                .map(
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
      }
    );
  }
}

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
              mFoc:provider.bulkFromMfocCtlr.text.trim(),
              foc:provider.bulkFromFocCtlr.text.trim(),
              pageIndex,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice:provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
            );
          },
          onPreviousPage: () {
            provider.fetchChangeCustomersReportAtPage(
              mFoc:provider.bulkFromMfocCtlr.text.trim(),
              foc:provider.bulkFromFocCtlr.text.trim(),
              provider.customersCurrentPageIndex - 1,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice:provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
            );
          },
          onNextPage: (callType) {
            provider.fetchChangeCustomersReportAtPage(
              mFoc:provider.bulkFromMfocCtlr.text.trim(),
              foc:provider.bulkFromFocCtlr.text.trim(),
              provider.customersCurrentPageIndex + 1,
              salesExecutiveQuery: provider.selectedSalesExecutive?['name'],
              salesManQuery: provider.selectedSalesMans?['name'],
              regionQuery: provider.selectedRegionForCustomerReport,
              serviceDayQuery: provider.selectedServiceDayFrom,
              routeNumber: provider.selectedRouteNoForReport,
              building: provider.selectedBuildingFrom,
              buildingNumber: provider.selectedBuildingNumberFrom,
              location: provider.selectedLocationFrom,
              customerPrice:provider.bulkFromPriceCtlr.text.trim(),
              customerStatus: provider.selectedCustomerStatusFrom,
              customerCategory: provider.selectedCustomerCategoryFrom,
              customerType: provider.selectedCustomerTypeFrom,
              customerVatCategory: provider.selectedVatCategoryFrom,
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
            ),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText,style: const TextStyle(color: Colors.white),),
          ),
        ],
      );
    },
  );
}