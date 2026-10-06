import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../Cashier(Web)/Controllers/cashierSettlementProvider.dart';
import '../../../Cashier(Web)/widgets/PaginationForSettlementWidget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/HeadCashierMainProvider.dart';


class HeadCashierSettlementReport extends StatelessWidget {
  HeadCashierSettlementReport({super.key});

  final ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<CashierSettlementProvider>(context, listen: false);
      final headMainPro = Provider.of<HeadCashierMainProvider>(context, listen: false);
      if (headMainPro.accessibleRegionNames.isEmpty) {
        await headMainPro.initAccessibleRegions();
      }
      String effectiveRegionId = provider.selectedRegionId ??
          headMainPro.selectedRegionFilterId ??
          (headMainPro.accessibleRegionIds.isNotEmpty ? headMainPro.accessibleRegionIds.first : '');
      String effectiveRegionName = provider.selectedRegionName ??
          headMainPro.selectedRegionFilter ??
          (headMainPro.accessibleRegionNames.isNotEmpty ? headMainPro.accessibleRegionNames.first : '');

      if (provider.selectedRegionId == null && effectiveRegionId.isNotEmpty) {
        provider.selectedRegionId = effectiveRegionId;
        provider.selectedRegionName = effectiveRegionName;
        await provider.fetchRoutes(effectiveRegionId);
      } else if (provider.routes.isEmpty && effectiveRegionId.isNotEmpty) {
        await provider.fetchRoutes(effectiveRegionId);
      }

      provider.setDefaultTodayDate();
      provider.fetchSettlements(isRefresh: true, from: 'head');
      provider.fetchTotalDocCount(from: 'head');
    });


    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                height: height / 10,
                width: width,
                decoration: const BoxDecoration(color: whiteFFFF),
                child: Row(
                  children: [
                    Consumer2<HeadCashierMainProvider, CashierSettlementProvider>(
                      builder: (context, headMainPro, settlePro, child) {
                        final List<String> allRegions = headMainPro.accessibleRegionNames
                            .map((e) => e.trim())
                            .where((e) => e.isNotEmpty && e != 'All')
                            .toSet()
                            .toList();

                        String? currentRegionName = settlePro.selectedRegionName ??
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
                                        String regionId = headMainPro.regionNameToIdMap[val] ?? val;
                                        await settlePro.setRegionFilter(regionId, val, from: 'head');
                                      }
                                    },
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: width / 100),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, provider, child) {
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
                                    provider.fetchSettlements(isRefresh: true,from: 'head');
                                    provider.fetchTotalDocCount(from: 'head');
                                  },
                                ),
                              ),
                            ),
                            if (validSelectedRouteNo != null) ...[
                              SizedBox(width: MediaQuery.of(context).size.width / 80),
                              GestureDetector(
                                onTap: () {
                                  provider.setSelectedRouteNo(null);
                                  provider.fetchSettlements(isRefresh: true,from: 'head');
                                  provider.fetchTotalDocCount(from: "head");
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
                      child:  Consumer<CashierSettlementProvider>(
                        builder: (context5,pro,child) {
                          return buildDropdownField(
                            'Staff Type',
                            ['Salesman','Sales Executive','Driver','Cashier'],
                            pro.selectedStaffType,
                                (value) {
                                  pro.tempFilterSelectedStaffType = value;
                                  pro.getStaff(value!);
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
                        child: Consumer<CashierSettlementProvider>(
                          builder: (contextss, value, child) {
                            return Container(
                              height: height / 17,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: const Color(0xFF9B9B9B)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 6,
                                    spreadRadius: -0.25,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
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
                    const DatePickersettlement(),
                    SizedBox(width: width / 100),
                    // MonthPicker(),
                    // SizedBox(width: width / 100),
                    Consumer<CashierSettlementProvider>(
                      builder: (context,provider,child) {
                        return InkWell(
                          onTap: () {
                            provider.filterSelectedStaffType =provider.tempFilterSelectedStaffType;
                            provider.selectedStaffId=provider.tempSelectedStaffId;
                            provider.startSettlementDate=provider.tempStartSettlementDate;
                            provider.endSettlementDate=provider.tempEndSettlementDate;
                            provider.fetchSettlements(isRefresh: true,from:'head');
                            provider.fetchTotalDocCount(from: 'head');
                          }, //extraProvider.searchAgreements(),
                          child: Container(
                            height: 40,
                            width: 80,
                            // padding: EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(27)),
                            alignment: Alignment.center,
                            child: Text_Widget(
                             text: 'Apply',
                             fontSize: 15,
                             fontweight: FontWeight.w500,
                             color: whiteF4F4,
                                                            ),
                          ),
                        );
                      }
                    ),
                    SizedBox(width: width / 80),
                    Consumer<CashierSettlementProvider>(
                      builder: (context, value10200, child) {
                        return InkWell(
                          onTap: value10200.isDownloadingSettlementExcel
                              ? null
                              : () {
                                  value10200.downloadSettlementReportExcel(
                                    context: context,
                                    from: 'head',
                                  );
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
                            child: value10200.isDownloadingSettlementExcel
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
                    Consumer2<CashierSettlementProvider,CashierProvider>(
                      builder: (context, value10,cashierPro, child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            cashierPro.selectedsettlementdate = "";
                            cashierPro.startCouponsDate = DateTime.now();
                            cashierPro.endCouponsDate = DateTime.now();
                            value10.setDefaultTodayDate();
                            value10.setSelectedRouteNo(null);
                            value10.clearDropdownData();
                            value10.resetAndFetchPendingTaskProvider(from: "head");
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
              Consumer<CashierSettlementProvider>(
                builder: (context, value, child) {
                  return SizedBox(
                    height: 60,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Card (AED)",
                            value: NumberFormat("#,##0.00").format(
                                value.settlements.fold(0.0, (sum, item) => sum + item.salesByCard)),
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Sales by Cash (AED)",
                            value: NumberFormat("#,##0.00").format(
                                value.settlements.fold(0.0, (sum, item) => sum + item.salesByCash)),
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Received Amount (AED)",
                            value: NumberFormat("#,##0.00").format(
                                value.settlements.fold(0.0, (sum, item) => sum + item.cashReceived)),
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Credit Amount (AED)",
                            value: NumberFormat("#,##0.00").format(
                                value.settlements.fold(0.0, (sum, item) => sum + item.credit)),
                          ),
                          SizedBox(width: width / 160),
                          _buildSummaryCard(
                            width: width,
                            label: "Excess Amount (AED)",
                            value: NumberFormat("#,##0.00").format(
                                value.settlements.fold(0.0, (sum, item) => sum + item.excessAmount)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: height / 30),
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
                                              width: width / 14,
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
                                                "Salesman",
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
                                                "Sales by Credit",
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
                                                "Shortage",
                                                style: GoogleFonts.poppins(
                                                  color: black1111,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),


                                            SizedBox(
                                              width: width / 5.5,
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
                                              width: width / 5.5,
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
                                          ],
                                        ),
                                      ),
                                      Flexible(
                                        fit: FlexFit.tight,
                                        child: Consumer<CashierSettlementProvider>(
                                            builder: (context, provider, child) {
                                              return    provider.isLoading && provider.settlements.isEmpty
                                                  ? SizedBox(
                                                height: height/2,
                                                width: width,
                                                child: const Center(child: CircularProgressIndicator()),
                                              ):
                                              SingleChildScrollView(
                                                controller: verticalScrollCT,
                                                scrollDirection: Axis.vertical,
                                                child: Consumer<CashierSettlementProvider>(
                                                  builder: (context, provider, child) {

                                                    if (provider.settlements.isEmpty) {
                                                      return Container(
                                                        height: height / 2,
                                                        width: width,
                                                        alignment: Alignment.topLeft,
                                                        child: Column(
                                                          // mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Text(
                                                              "No records found",
                                                              style: GoogleFonts.poppins(
                                                                color: Colors.black54,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 14,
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
                                                    double totelRec = provider.settlements.fold(0.0, (sum, item) => sum + item.cashReceived);
                                                    double totelPending = provider.settlements.fold(0.0, (sum, item) => sum + item.pendingAmount);
                                                    return Column(
                                                      children: [
                                                        Table(
                                                          columnWidths: {
                                                            0: FixedColumnWidth(width / 14),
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
                                                            18: FixedColumnWidth(width / 5.5),
                                                            19: FixedColumnWidth(width / 5.5),
                                                            20: FixedColumnWidth(width / 5.5),
                                                          },
                                                          children: List.generate(provider.settlements.length, (index) {
                                                            Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                                            final settlement = provider.settlements[index];
                                                            return TableRow(
                                                              decoration: BoxDecoration(color: colorRow),
                                                              children: [
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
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
                                                                      child: Consumer<CashierSettlementProvider>(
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
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: Consumer<CashierSettlementProvider>(
                                                                        builder: (context, value100, child) {
                                                                          return Text(
                                                                            settlement.addedTime,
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
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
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
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 15,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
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
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 15,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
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
                                                                                    text: settlement.salesByCash.toStringAsFixed(2),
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
                                                                                settlement.salesByCashCount.toStringAsFixed(0),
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
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: Row(
                                                                        mainAxisSize: MainAxisSize.min,
                                                                        children: [
                                                                          Flexible(
                                                                            child: RichText(
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: settlement.salesByCard.toStringAsFixed(2),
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
                                                                                settlement.salesByCardCount.toStringAsFixed(0),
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
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: Row(
                                                                        mainAxisSize: MainAxisSize.min,
                                                                        children: [
                                                                          Flexible(
                                                                            child: RichText(
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: settlement.salesByCredit.toStringAsFixed(2),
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
                                                                                settlement.salesByCreditCount.toStringAsFixed(0),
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
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: settlement.receivableAmount.toStringAsFixed(2),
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
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 15,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: settlement.cashReceived.toStringAsFixed(2),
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
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 15,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: settlement.credit.toStringAsFixed(2),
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
                                                                  ),
                                                                ),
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
                                                              ],
                                                            );
                                                          }),
                                                        ),

                                                        if (provider.isLoading)
                                                          const Padding(
                                                            padding: EdgeInsets.all(16),
                                                            child: Center(child: CircularProgressIndicator()),
                                                          ),

                                                        Table(
                                                          columnWidths: {
                                                            0: FixedColumnWidth(width / 14),
                                                            1: FixedColumnWidth(width / 10),
                                                            2: FixedColumnWidth(width / 8),
                                                            3: FixedColumnWidth(width / 9),
                                                            4: FixedColumnWidth(width / 9),
                                                            5: FixedColumnWidth(width / 5.8),
                                                            6: FixedColumnWidth(width / 6),
                                                            7: FixedColumnWidth(width / 6),
                                                            8: FixedColumnWidth(width / 6),
                                                            9: FixedColumnWidth(width / 6),
                                                            10: FixedColumnWidth(width / 5.5),
                                                            11: FixedColumnWidth(width / 5.5),
                                                          },
                                                          children: [
                                                            TableRow(
                                                              decoration: BoxDecoration(color: blueDBF3),
                                                              children: [
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Text(
                                                                      "",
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
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: totalSalesByCard.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: totalSalesByCredit.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: totalSalesByCash.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: totalCredit.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text:totelRec.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                TableCell(
                                                                  child: Container(
                                                                    alignment: Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 5),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text:totelPending.toStringAsFixed(2),
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight: wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                ),
                                              );
                                            }
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      const PaginationForSettlementWidget(from: 'head',),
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

class DatePickersettlement extends StatelessWidget {
  const DatePickersettlement();

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierSettlementProvider>(
        builder: (context, provider, _){
        return InkWell(
          onTap: (){
            _showDatePicker(context,provider);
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
                  provider.tempStartSettlementDate == null
                      ? 'Date Filter'
                      : provider.tempEndSettlementDate == null ||
                              (provider.tempStartSettlementDate!.year == provider.tempEndSettlementDate!.year &&
                                  provider.tempStartSettlementDate!.month == provider.tempEndSettlementDate!.month &&
                                  provider.tempStartSettlementDate!.day == provider.tempEndSettlementDate!.day)
                          ? DateFormat('dd MMM yyyy').format(provider.tempStartSettlementDate!)
                          : "${DateFormat('dd MMM yyyy').format(provider.tempStartSettlementDate!)} - ${DateFormat('dd MMM yyyy').format(provider.tempEndSettlementDate!)}",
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
      BuildContext context, CashierSettlementProvider provider) async {
    PickerDateRange? pickedRange;

    // Pre-fill manual controllers with existing dates if any
    final startController = TextEditingController(
        text: provider.tempStartSettlementDate != null
            ? "${provider.tempStartSettlementDate!.day.toString().padLeft(2, '0')}/${provider.tempStartSettlementDate!.month.toString().padLeft(2, '0')}/${provider.tempStartSettlementDate!.year}"
            : "");
    final endController = TextEditingController(
        text: provider.tempEndSettlementDate != null
            ? "${provider.tempEndSettlementDate!.day.toString().padLeft(2, '0')}/${provider.tempEndSettlementDate!.month.toString().padLeft(2, '0')}/${provider.tempEndSettlementDate!.year}"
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
                        initialSelectedRange:
                            provider.tempStartSettlementDate != null &&
                                    provider.tempEndSettlementDate != null
                                ? PickerDateRange(
                                    provider.tempStartSettlementDate!,
                                    provider.tempEndSettlementDate!)
                                : null,
                        minDate: provider.selectedMonth != null
                            ? DateTime(
                                provider.selectedMonthDate!.year,
                                provider.selectedMonthDate!.month,
                                1,
                              )
                            : DateTime(2020),
                        maxDate: provider.selectedMonth != null
                            ? DateTime(
                                provider.selectedMonthDate!.year,
                                provider.selectedMonthDate!.month + 1,
                                0, // last day of selected month
                              )
                            : DateTime.now(),
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          setDialogState(() {
                            pickedRange = args.value;
                          });
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child:
                      const Text("Cancel", style: TextStyle(color: Colors.grey)),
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
                        provider.setHeadDateFilter(start, end);
                      } catch (e) {
                        debugPrint("Invalid date format entered");
                      }
                    } else {
                      if (pickedRange != null &&
                          pickedRange!.startDate != null) {
                        final selectedStart = pickedRange!.startDate!;
                        final selectedEnd =
                            pickedRange!.endDate ?? selectedStart;
                        Navigator.pop(dialogContext);
                        provider.setHeadDateFilter(selectedStart, selectedEnd);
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

class MonthPicker extends StatelessWidget {
  const MonthPicker();

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierSettlementProvider>(
        builder: (context, dateProvider, _){
        return InkWell(
          onTap: (){
            dateProvider.selectMonth(context);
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

  Future<void> _showDatePicker(
      BuildContext context, CashierProvider dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectSettlementDate(formattedDate);
      Provider.of<CashierSettlementProvider>(context, listen: false)
          .setDateFilter(formattedDate);
    }
  }
}

Widget _buildSummaryCard({
  required double width,
  required String label,
  required String value,
}) {
  return Container(
    height: 60,
    width: width / 7.8,
    decoration: BoxDecoration(
      color: blueF3FF,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text_Widget(
          text: label,
          fontSize: 10,
          fontweight: wt400,
          color: grey5454,
        ),
        sizedBoxHT8,
        Text_Widget(
          text: value,
          fontSize: 14,
          fontweight: wt700,
          color: blue3F9D,
        ),
      ],
    ),
  );
}