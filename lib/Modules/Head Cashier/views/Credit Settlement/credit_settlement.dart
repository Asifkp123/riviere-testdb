import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import 'dart:math' as math;

import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/HeadCashierMainProvider.dart';

class HeadCashierCreditSettlement extends StatelessWidget {
  String regionID;
  HeadCashierCreditSettlement({super.key,required this.regionID});

  final List<String> _locations = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Umm Al Qaiwain',
    'Fujairah'
    'Ajman',
    'Ras Al Khaimah'
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<HeadCashierProvider>(context, listen: false);
      final headMainPro = Provider.of<HeadCashierMainProvider>(context, listen: false);
      if (headMainPro.accessibleRegionNames.isEmpty) {
        await headMainPro.initAccessibleRegions();
      }
      String effectiveRegionId = provider.selectedRegionId ??
          headMainPro.selectedRegionFilterId ??
          (headMainPro.accessibleRegionIds.isNotEmpty ? headMainPro.accessibleRegionIds.first : regionID);
      String effectiveRegionName = provider.selectedRegionName ??
          headMainPro.selectedRegionFilter ??
          (headMainPro.accessibleRegionNames.isNotEmpty ? headMainPro.accessibleRegionNames.first : '');

      if (provider.selectedRegionId == null && effectiveRegionId.isNotEmpty) {
        provider.selectedRegionId = effectiveRegionId;
        provider.selectedRegionName = effectiveRegionName;
        await provider.refreshSettlements(effectiveRegionId);
      } else if (provider.startCreditHeadDate == null) {
        await provider.refreshSettlements(effectiveRegionId);
      }
    });

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    height: height / 13,
                    width: width / 5,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Total Credit Amount (AED)",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 10)),
                        Text(NumberFormat("#,##0.00").format(value.todayCreditAmountOneDayBack),
                            style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                  Container(
                    height: height / 13,
                    width: width / 5,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Today Credit (AED)",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 10)),
                        Text(NumberFormat("#,##0.00").format(value.totalCreditAmount),
                            style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                  Container(
                    height: height / 13,
                    width: width / 5,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Amount Paid (AED)",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 10)),
                        Text(NumberFormat("#,##0.00").format(value.totalReceivedAmount),
                            style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                  Container(
                    height: height / 13,
                    width: width / 5,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: blueDBF3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Total Credit Balance",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 10)),
                        Text(NumberFormat("#,##0.00").format(value.totalPendingAmount),
                            style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height / 40),
            CreditSettlementReport(context,regionID),
          ],
        );
      }),
    );
  }
} 

Widget CreditSettlementReport(BuildContext context,String regionID) {
  ScrollController verticalScrollCT = ScrollController();
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              height: height / 10,
              width: width,
              decoration: const BoxDecoration(color: whiteFFFF),
              child: Row(
                children: [
                  // 1. Region Dropdown
                  Consumer2<HeadCashierMainProvider, HeadCashierProvider>(
                    builder: (context, headMainPro, creditPro, child) {
                      final List<String> allRegions = headMainPro.accessibleRegionNames
                          .map((e) => e.trim())
                          .where((e) => e.isNotEmpty && e != 'All')
                          .toSet()
                          .toList();

                      String? currentRegionName = creditPro.selectedRegionName ??
                          (headMainPro.selectedRegionFilter.isNotEmpty && allRegions.contains(headMainPro.selectedRegionFilter)
                              ? headMainPro.selectedRegionFilter
                              : (allRegions.isNotEmpty ? allRegions.first : null));

                      return Container(
                        height: 40,
                        width: MediaQuery.of(context).size.width / 9,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.withOpacity(0.5)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: (currentRegionName != null && allRegions.contains(currentRegionName))
                                ? currentRegionName
                                : null,
                            hint: Text(
                              allRegions.isEmpty ? "No Region" : "Select Region",
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF545454),
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                            isExpanded: true,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            items: allRegions.map((regionName) {
                              return DropdownMenuItem<String>(
                                value: regionName,
                                child: Text(
                                  regionName,
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xFF111111),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: allRegions.isEmpty
                                ? null
                                : (val) async {
                                    if (val != null) {
                                      String regId = headMainPro.regionNameToIdMap[val] ?? val;
                                      await creditPro.setRegionFilter(regId, val);
                                    }
                                  },
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: width / 100),
                  Consumer<HeadCashierProvider>(
                    builder: (context, provider, child) {
                      String effectiveRegion = provider.selectedRegionId ?? regionID;
                      String? validSelectedRouteNo = provider.selectedRouteNo != null &&
                          provider.routes.any((route) => route['ROUTE_NO'] == provider.selectedRouteNo)
                          ? provider.selectedRouteNo
                          : null;

                      return Row(
                        children: [
                          Container(
                            height: 40,
                            width: MediaQuery.of(context).size.width / 10,
                            decoration: BoxDecoration(
                              color: Colors.white, // whiteFFFF
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey.withOpacity(0.5)), // grey9B9B
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: validSelectedRouteNo,
                                hint: Text(
                                  provider.routes.isEmpty ? "No Routes" : "Select Route",
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xFF545454),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                                isExpanded: true,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                items: provider.routes.map((route) {
                                  return DropdownMenuItem<String>(
                                    value: route['ROUTE_NO'],
                                    child: Text(
                                      route['ROUTE_NO'],
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF111111),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: provider.routes.isEmpty
                                    ? null
                                    : (value) {
                                  provider.setSelectedRouteNo(value);
                                  provider.getCreditSettlementReport(effectiveRegion);

                                },
                              ),
                            ),
                          ),
                          if (validSelectedRouteNo != null) ...[
                            SizedBox(width: MediaQuery.of(context).size.width / 80),
                            GestureDetector(
                              onTap: () {
                                provider.setSelectedRouteNo(null);
                                provider.getCreditSettlementReport(effectiveRegion);
                              },
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: const Offset(0, 4),
                                      blurRadius: 4,
                                      spreadRadius: -1,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.red,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  SizedBox(width: width / 100),
                  Expanded(
                    child:  Consumer<HeadCashierProvider>(
                        builder: (context5,pro,child) {
                          String effectiveRegion = pro.selectedRegionId ?? regionID;
                          return buildDropdownField(
                            'Staff Type',
                            ['Salesman','Executive','Driver','Cashier'],
                            pro.selectedStaffType,
                                (value) {
                              pro.filterSelectedStaffType = value;
                              pro.selectedStaffId = null;
                              pro.selectedStaffName = null;
                              pro.getStaff(value!, effectiveRegion);
                              pro.getCreditSettlementReport(effectiveRegion);
                            },
                            100,
                            height / 17,
                            width / 125,
                            16,
                          );
                        }
                    ),
                  ),
                  SizedBox(width: width / 100),
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        canvasColor: Colors.white,
                        shadowColor: Colors.transparent,
                        highlightColor: Colors.white,
                        hoverColor: Colors.white,
                        focusColor: Colors.white,
                      ),
                      child: Consumer<HeadCashierProvider>(
                        builder: (contextss, value, child) {
                          String effectiveRegion = value.selectedRegionId ?? regionID;
                          return Container(
                            height: height / 17,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: const Color(0xFF9B9B9B)),
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child:
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  padding: EdgeInsets.zero,
                                  isExpanded: true,

                                  icon: Icon(
                                    Icons.arrow_drop_down,
                                    color: value.hasSearched
                                        ? const Color(0xFF9B9B9B)
                                        : Colors.grey.shade300,
                                    size: width / 70,
                                  ),

                                  hint: Text(
                                    value.selectedStaffName?.isNotEmpty == true
                                        ? value.selectedStaffName!
                                        : "Select Staff...",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: width / 125,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),

                                  value: value.selectedStaffName?.isNotEmpty == true
                                      ? value.selectedStaffName
                                      : null,

                                  // 🔥 ENABLE ONLY IF LOADED
                                  onChanged: value.hasSearched && value.staffList.isNotEmpty
                                      ? (newValue) {
                                    final selected = value.staffList
                                        .firstWhere((e) => e.staffName == newValue);

                                    value.setSelectedStaff(
                                        selected.staffName, selected.id);
                                    value.getCreditSettlementReport(effectiveRegion);

                                  }
                                      : null,

                                  dropdownColor: Colors.white,

                                  selectedItemBuilder: (BuildContext context) {
                                    return value.staffList.map<Widget>((staffItem) {
                                      return Container(
                                        alignment: Alignment.centerLeft,
                                        padding: const EdgeInsets.only(left: 0),
                                        child: Text(
                                          staffItem.staffName,
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      );
                                    }).toList();
                                  },

                                  items: value.selectedStaffType.value != null
                                      ? value.staffList
                                      .map<DropdownMenuItem<String>>((staffItem) {
                                    return DropdownMenuItem<String>(
                                      value: staffItem.staffName,
                                      child: Container(
                                        color: Colors.white,
                                        child: Text(
                                          staffItem.staffName,
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    );
                                  }).toList()
                                      : [],

                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    backgroundColor: Colors.white,
                                  ),

                                  menuMaxHeight: 200,
                                  alignment: AlignmentDirectional.centerStart,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: width / 100),
                  Consumer<HeadCashierProvider>(
                    builder: (context, val, child) {
                      return DatePickersettlement(regionID: val.selectedRegionId ?? regionID);
                    },
                  ),
                  SizedBox(width: width / 100),
                  Consumer<HeadCashierProvider>(
                    builder: (context, value10200, child) {
                      return InkWell(
                        onTap: value10200.isDownloadingCreditSettlementExcel
                            ? null
                            : () {
                                value10200.downloadCreditSettlementReportExcel(
                                    context, value10200.selectedRegionId ?? regionID);
                              },
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF000000).withOpacity(0.2),
                                offset: const Offset(0, 4),
                                blurRadius: 4,
                                spreadRadius: -1,
                              ),
                            ],
                          ),
                          child: value10200.isDownloadingCreditSettlementExcel
                              ? const Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                                    ),
                                  ),
                                )
                              : Image.asset(
                                  "assets/icons/excel.png",
                                  scale: 5,
                                ),
                        ),
                      );
                    },
                  ),
                  Consumer<HeadCashierProvider>(
                    builder: (context, value10, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () {
                          value10.refreshSettlements(value10.selectedRegionId ?? regionID);
                        },
                        child: Container(
                          width: width / 40,
                          height: height / 17,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: Icon(Icons.replay, color: Colors.white, size: width / 50),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                // Remove the fixed height to allow natural sizing
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Consumer<MainProvider>(builder: (context, val, child) {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: tableblue,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                height: 54,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.only(left: 18),
                                      width: width / 12,
                                      child: Text(
                                        "Sl No",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.only(left: 18),
                                      width: width / 9,
                                      child: Text(
                                        "Date",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 10,
                                      child: Text(
                                        "Time",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Cashier",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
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
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Salesman",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 7,
                                      child: Text(
                                        "Credit Amount",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 9,
                                      child: Text(
                                        "Amount Paid",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text(
                                        "Credit Balance",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Scrollbar(
                                  controller: verticalScrollCT,
                                  scrollbarOrientation: ScrollbarOrientation.right,
                                  thumbVisibility: true,
                                  thickness: 8,
                                  child: SingleChildScrollView(
                                    controller: verticalScrollCT,
                                    physics: const BouncingScrollPhysics(),
                                    scrollDirection: Axis.vertical,
                                    child: Consumer2<HeadCashierProvider, PaginationProvider>(
                                      builder: (context, provider, paginationProvider, _) {
                                        if (provider.isLoadingSettlements) {
                                          return SizedBox(
                                            height: height/2,
                                            width: width/1.5,
                                            child: const Center(
                                              child: CircularProgressIndicator(
                                                color: blue3F9D,
                                              ),
                                            ),
                                          );
                                        }
                                        final items = provider.filteredSettlements;
                                        final itemsPerPage = paginationProvider.itemsPerPage;
                                        // Ensure at least 1 page even if no items
                                        final totalPages = items.isEmpty ? 1 : (items.length / itemsPerPage).ceil();
                                        final currentPage = paginationProvider.currentPage.clamp(1, totalPages);
                                        final startIndex = (currentPage - 1) * itemsPerPage;
                                        final endIndex = math.min(startIndex + itemsPerPage, items.length);
                                        final paginatedItems = items.isEmpty ? [] : items.sublist(startIndex, endIndex);

                                        return Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            items.isNotEmpty
                                                ? Table(
                                              columnWidths: {
                                                0: FixedColumnWidth(width / 12),
                                                1: FixedColumnWidth(width / 9),
                                                2: FixedColumnWidth(width / 10),
                                                3: FixedColumnWidth(width / 7),
                                                4: FixedColumnWidth(width / 9),
                                                5: FixedColumnWidth(width / 7),
                                                6: FixedColumnWidth(width / 7),
                                                7: FixedColumnWidth(width / 9),
                                                8: FixedColumnWidth(width / 8),
                                              },
                                              children: List.generate(paginatedItems.length, (index) {
                                                final settlement = paginatedItems[index];
                                                bool isEven = index.isEven;
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                    color: isEven ? Colors.white : whiteF4F4,
                                                  ),
                                                  children: [
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 5),
                                                          child: Text(
                                                            "${startIndex + index + 1}",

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
                                                        padding: const EdgeInsets.only(left: 18),
                                                        child: Text(
                                                          DateFormat('dd/MM/yyyy').format(settlement.settlementDate),
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          DateFormat('hh:mm a').format(settlement.settlementDate),
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          settlement.addedByName,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          settlement.salesmanRoute,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          settlement.salesmanName,
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          "${settlement.totalCredit.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          "${settlement.receivedAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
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
                                                          "${settlement.pendingAmount.toStringAsFixed(2)} AED",
                                                          style: GoogleFonts.poppins(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }),
                                            )
                                                : Center(
                                              child: Text(
                                                "No settlements found",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                    // Place pagination outside the scroll view to ensure it's always at the bottom
                    SizedBox(height: 16),
                    Consumer<PaginationProvider>(
                      builder: (context, paginationProvider, _) {
                        final items = Provider.of<HeadCashierProvider>(context, listen: false).filteredSettlements;
                        final itemsPerPage = paginationProvider.itemsPerPage;
                        final totalPages = items.isEmpty ? 1 : (items.length / itemsPerPage).ceil();
                        return _buildPagination(totalPages, paginationProvider);
                      },
                    ),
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

Widget _buildPagination(int totalPages, PaginationProvider provider) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: const BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Color(0x1F000000),
          offset: Offset(0, -1),
          blurRadius: 16.6,
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous page button
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: provider.currentPage > 1
              ? () => provider.setPage(provider.currentPage - 1) // Same logic as numbers!
              : null,
          color: provider.currentPage > 1 ? const Color(0xFF3F9DE0) : Colors.grey,
        ),

        // First page
        _buildPageButton(1, provider),
        // Ellipsis if needed
        if (provider.currentPage > 3)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('...', style: TextStyle(color: Colors.grey)),
          ),
        // Current page and surrounding pages
        for (int i = math.max(2, provider.currentPage - 1);
        i <= math.min(totalPages - 1, provider.currentPage + 1);
        i++)
          _buildPageButton(i, provider),
        // Ellipsis if needed
        if (provider.currentPage < totalPages - 2)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('...', style: TextStyle(color: Colors.grey)),
          ),
        // Last page
        if (totalPages > 1) _buildPageButton(totalPages, provider),
        // Next page button
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: provider.currentPage < totalPages
              ? () => provider.setPage(provider.currentPage + 1) // Same logic as numbers!
              : null,
          color: provider.currentPage < totalPages ? const Color(0xFF3F9DE0) : Colors.grey,
        ),
      ],
    ),
  );
}

Widget _buildPageButton(int pageNum, PaginationProvider provider) {
  return TextButton(
    onPressed: () => provider.setPage(pageNum),
    child: Text(
      '$pageNum',
      style: TextStyle(
        color: provider.currentPage == pageNum ? const Color(0xFF3F9DE0) : Colors.grey,
        fontWeight: provider.currentPage == pageNum ? FontWeight.bold : FontWeight.normal,
      ),
    ),
  );
}

class DatePickersettlement extends StatelessWidget {
  String regionID;
  DatePickersettlement({super.key,required this.regionID});

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierProvider>(
        builder: (context, dateProvider, _){
          return InkWell(
            onTap: (){
              _showDatePicker(context,regionID,dateProvider);
            },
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    dateProvider.startCreditHeadDate == null
                        ? 'Date Filter'
                        : dateProvider.endCreditHeadDate == null ||
                                (dateProvider.startCreditHeadDate!.year == dateProvider.endCreditHeadDate!.year &&
                                    dateProvider.startCreditHeadDate!.month == dateProvider.endCreditHeadDate!.month &&
                                    dateProvider.startCreditHeadDate!.day == dateProvider.endCreditHeadDate!.day)
                            ? DateFormat('dd MMM yyyy').format(dateProvider.startCreditHeadDate!)
                            : "${DateFormat('dd MMM yyyy').format(dateProvider.startCreditHeadDate!)} - ${DateFormat('dd MMM yyyy').format(dateProvider.endCreditHeadDate!)}",
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 25),
                  const Icon(Icons.calendar_month),
                ],
              ),
            ),
          );
        }
    );
  }

  Future<void> _showDatePicker(
      BuildContext context,String regionID,HeadCashierProvider provider) async {

    PickerDateRange? pickedRange;

    // Pre-fill manual controllers with existing dates if any
    final startController = TextEditingController(
        text: provider.startCreditHeadDate != null
            ? "${provider.startCreditHeadDate!.day.toString().padLeft(2, '0')}/${provider.startCreditHeadDate!.month.toString().padLeft(2, '0')}/${provider.startCreditHeadDate!.year}"
            : "");
    final endController = TextEditingController(
        text: provider.endCreditHeadDate != null
            ? "${provider.endCreditHeadDate!.day.toString().padLeft(2, '0')}/${provider.endCreditHeadDate!.month.toString().padLeft(2, '0')}/${provider.endCreditHeadDate!.year}"
            : "");

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) {
        bool isManual = false;
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isManual ? "Enter Dates" : "Select Date Range",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(
                        isManual ? Icons.calendar_today : Icons.edit,
                        color: Colors.blue),
                    onPressed: () =>
                        setDialogState(() => isManual = !isManual),
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                height: 300,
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
                              SettlementDateInputFormatter(),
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
                              SettlementDateInputFormatter(),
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
                        selectionMode: DateRangePickerSelectionMode.range,
                        initialSelectedRange: provider.selectedMonthDate != null
                            ? PickerDateRange(
                          DateTime(provider.selectedMonthDate!.year, provider.selectedMonthDate!.month, 1), // start of month
                          DateTime(provider.selectedMonthDate!.year, provider.selectedMonthDate!.month + 1, 0), // end of month
                        )
                            : (provider.startCreditHeadDate != null && provider.endCreditHeadDate != null
                            ? PickerDateRange(
                          provider.startCreditHeadDate!,
                          provider.endCreditHeadDate!,
                        )
                            : null),
                        minDate: provider.selectedMonthDate != null?DateTime(provider.selectedMonthDate!.year, provider.selectedMonthDate!.month, 1):DateTime(2020),
                        maxDate:provider.selectedMonthDate != null?  DateTime(provider.selectedMonthDate!.year, provider.selectedMonthDate!.month + 1, 0): DateTime.now(),
                        onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                          setDialogState(() {
                            pickedRange = args.value;
                          });
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (isManual) {
                      try {
                        List<String> d1 = startController.text.split('/');
                        List<String> d2 = endController.text.split('/');
                        DateTime start = DateTime(
                            int.parse(d1[2]),
                            int.parse(d1[1]),
                            int.parse(d1[0]));
                        DateTime end = DateTime(
                            int.parse(d2[2]),
                            int.parse(d2[1]),
                            int.parse(d2[0]));
                        Navigator.pop(dialogContext);

                        provider.startCreditHeadDate = start;
                        provider.endCreditHeadDate = end;
                        provider.filterStartDate = start;
                        provider.filterEndDate = end;
                        provider.getCreditSettlementReport(regionID);
                        provider.fetchRoutes(regionID, startDate: start, endDate: end);
                      } catch (e) {
                        debugPrint("Invalid date format entered");
                      }
                    } else {
                      if (pickedRange != null && pickedRange!.startDate != null) {
                        final selectedStart = pickedRange!.startDate!;
                        final selectedEnd = pickedRange!.endDate ?? selectedStart;

                        Navigator.pop(dialogContext);

                        provider.startCreditHeadDate = selectedStart;
                        provider.endCreditHeadDate = selectedEnd;
                        provider.filterStartDate = selectedStart;
                        provider.filterEndDate = selectedEnd;
                        provider.getCreditSettlementReport(regionID);
                        provider.fetchRoutes(regionID, startDate: selectedStart, endDate: selectedEnd);
                      }
                    }
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

  }
}

class MonthPicker extends StatelessWidget {
  String regionID;
   MonthPicker({super.key,required this.regionID});

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierProvider>(
        builder: (context, dateProvider, _){
          return InkWell(
            onTap: (){
              dateProvider.selectMonth(context,regionID);
            },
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    (dateProvider.selectedMonth ?? '').isNotEmpty
                        ? dateProvider.selectedMonth!
                        : 'Month',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(width: 25),
                  const Icon(Icons.calendar_month),
                ],
              ),
            ),
          );
        }
    );
  }

}

/// Auto-inserts slashes for DD/MM/YYYY date input format.
class SettlementDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip all slashes to get raw digits only
    String digits = newValue.text.replaceAll('/', '');

    // Limit to 8 digits (DDMMYYYY)
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // Build formatted string with auto slashes at positions 2 and 4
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
