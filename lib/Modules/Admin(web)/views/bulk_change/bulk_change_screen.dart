import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/report_section_widgets.dart';
import 'change_screen.dart';

class BulkChangeScreen extends StatelessWidget {
  const BulkChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    final regions = [
      'All',
      ...provider.allRegionsList.map((e) => e.regionName.toString()).toSet()
    ];

    return Container(
      decoration: BoxDecoration(
        color: clFFFFFF,
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.05),
            spreadRadius: -4,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.10),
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
              buildHeader(context),
              sizedBoxHT10,
              buildFilterRow(regions),
              sizedBoxHT10,
              Expanded(
                  child: Container(
                      color: clFFFFFF,
                      padding: const EdgeInsets.all(8),
                      child: buildList(provider))),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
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
              callNext(ChangeScreen(), context);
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

  Widget buildFilterRow(List<String> regions) {
    return Consumer<AdminProvider>(builder: (context, provider, child) {
      return Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: cl000000.withOpacity(0.10),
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
                            color: clFFFFFF.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 11, vertical: 1),
                          child: Text(
                            provider.bulkChangeList.length.toString(),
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
                    if (region == "All") {
                      await provider.fetchBulkChangeReport('All');
                    } else {
                      await provider.fetchBulkChangeReport(region);
                    }
                  },
                  selectedColor: const Color(0xff2C3F9D),
                  backgroundColor: clFFFFFF,
                  elevation: 4,
                  shadowColor: const Color(0xff0C0C0D).withOpacity(0.15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(
                      width: 1,
                      color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                    ),
                  ),
                );
              }),
              Container(
                height: 40,
                width: 215,
                decoration: BoxDecoration(
                  color: clFFFFFF,
                  borderRadius: BorderRadius.circular(30.0),
                  border:
                      Border.all(width: 0.86, color: const Color(0xff9b9b9b)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.05),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: const Color(0xff0C0C0D).withOpacity(0.10),
                      spreadRadius: -1,
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (value) {
                    provider.updateSearch(value);
                  },
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  decoration: InputDecoration(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    hintText: "Search here",
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: cl9B9B9B,
                    ),
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Icon(Icons.search, color: black1111),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 50,
                height: 50,
                child: ExcelDownloadButton(
                    onTap:()async{
                      final filteredList = provider.bulkChangeList.where((item) {
                        if (provider.searchQuery.isEmpty) return true;
                        final query = provider.searchQuery.toLowerCase();
                        return item.fromRegion.toLowerCase().contains(query) ||
                            item.fromRoute.toLowerCase().contains(query) ||
                            item.fromLocation.toLowerCase().contains(query) ||
                            item.fromBuilding.toLowerCase().contains(query) ||
                            item.fromBuildingNumber.toLowerCase().contains(query) ||
                            item.fromSalesExecutive.toLowerCase().contains(query) ||
                            item.fromSalesMan.toLowerCase().contains(query) ||
                            item.fromCustomerPrice.toString().toLowerCase().contains(query)||
                            item.fromFoc.toString().toLowerCase().contains(query)||
                            item.fromMfoc.toString().toLowerCase().contains(query)||
                            item.fromCustomerStatus.toLowerCase().contains(query)||
                            item.fromVatCategory.toLowerCase().contains(query)||
                            item.fromCustomerCategory.toLowerCase().contains(query)||
                            item.fromCustomerType.toLowerCase().contains(query)||
                            item.toRegion.toLowerCase().contains(query) ||
                            item.toRoute.toLowerCase().contains(query) ||
                            item.toLocation.toLowerCase().contains(query) ||
                            item.toBuilding.toLowerCase().contains(query) ||
                            item.toBuildingNumber.toLowerCase().contains(query) ||
                            item.toSalesExecutive.toLowerCase().contains(query) ||
                            item.toSalesMan.toLowerCase().contains(query)||
                            item.toCustomerPrice.toString().toLowerCase().contains(query)||
                            item.toFoc.toString().toLowerCase().contains(query)||
                            item.toMfoc.toString().toLowerCase().contains(query)||
                            item.toCustomerStatus.toLowerCase().contains(query)||
                            item.toVatCategory.toLowerCase().contains(query)||
                            item.toCustomerType.toLowerCase().contains(query)||
                            item.toCustomerCategory.toLowerCase().contains(query);
                      }).toList();
                      print("Bulk List Count: ${provider.bulkChangeList.length}");
                      print("Filtered List Count: ${filteredList.length}");
                     await provider.downloadBulkChangeReportAsExcelApi(region: provider.selectedRegion);}
                ),
              ),
            ],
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
    final filteredList = provider.bulkChangeList.where((item) {
      if (provider.searchQuery.isEmpty) return true;
      final query = provider.searchQuery.toLowerCase();
      return item.fromRegion.toLowerCase().contains(query) ||
          item.fromRoute.toLowerCase().contains(query) ||
          item.fromLocation.toLowerCase().contains(query) ||
          item.fromBuilding.toLowerCase().contains(query) ||
          item.fromBuildingNumber.toLowerCase().contains(query) ||
          item.fromSalesExecutive.toLowerCase().contains(query) ||
          item.fromSalesMan.toLowerCase().contains(query) ||
          item.fromCustomerPrice.toString().toLowerCase().contains(query)||
          item.fromFoc.toString().toLowerCase().contains(query)||
          item.fromMfoc.toString().toLowerCase().contains(query)||
          item.fromCustomerStatus.toLowerCase().contains(query)||
          item.fromVatCategory.toLowerCase().contains(query)||
          item.fromCustomerCategory.toLowerCase().contains(query)||
          item.fromCustomerType.toLowerCase().contains(query)||
      item.toRegion.toLowerCase().contains(query) ||
          item.toRoute.toLowerCase().contains(query) ||
          item.toLocation.toLowerCase().contains(query) ||
          item.toBuilding.toLowerCase().contains(query) ||
          item.toBuildingNumber.toLowerCase().contains(query) ||
          item.toSalesExecutive.toLowerCase().contains(query) ||
          item.toSalesMan.toLowerCase().contains(query)||
          item.toCustomerPrice.toString().toLowerCase().contains(query)||
          item.toFoc.toString().toLowerCase().contains(query)||
          item.toMfoc.toString().toLowerCase().contains(query)||
          item.toCustomerStatus.toLowerCase().contains(query)||
          item.toVatCategory.toLowerCase().contains(query)||
          item.toCustomerType.toLowerCase().contains(query)||
          item.toCustomerCategory.toLowerCase().contains(query);
    }).toList();

    if (filteredList.isEmpty) {
      return Center(
        child: Text(
          "No results found!",
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.separated(
      itemCount: filteredList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = filteredList[index];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: clFFFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: greyEBEB, width: 1),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${index + 1}.",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                  child: buildColumn(
                      "From",
                      item.fromRegion,
                      item.fromRoute,
                      item.fromLocation,
                      item.fromSalesExecutive,
                      // item.fromSalesMan,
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
                    item.fromSection
                  )),

              sizedBoxWT20,
              Expanded(
                  child: buildColumn(
                      "To",
                      item.toRegion,
                      item.toRoute,
                      item.toLocation,
                      item.toSalesExecutive,
                      // item.toSalesMan,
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
                    item.toSection
                  )),
              Text(
                DateFormat("dd-MM-yyyy").format(item.addedTime!),
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: grey5454,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildColumn(
    String title,
    String region,
    String route,
    String location,
    String salesExecutive,
    // String salesman,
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
        Text(title,
            style: bold.copyWith(
                fontSize: 16, fontWeight: FontWeight.w600, color: grey5454)),
        const SizedBox(height: 10),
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
        // infoRow("Salesman", salesman, bold, normal),
        infoRow("Building", building, bold, normal),
        infoRow("Building Number", buildingNumber, bold, normal),
        infoRow("Service Day", serviceDay, bold, normal),
      ],
    );
  }

  Widget infoRow(String label, String value, TextStyle bold, TextStyle normal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: normal.copyWith(color: grey5454, fontSize: 16)),
          ),
          Expanded(
            child: Text(value,
                style: bold.copyWith(color: black1111, fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
