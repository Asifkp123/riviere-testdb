import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/all_new_enquiry_for_admin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../Admin(web)/controllers/pagination_provider.dart';
import '../../../../Admin(web)/widgets/custom_dropdown_widget.dart';

class BranchNewEnquiries extends StatefulWidget {
  final String routeNo, regionID, regionName;
  const BranchNewEnquiries({
    super.key,
    required this.routeNo,
    required this.regionID,
    required this.regionName,
  });

  @override
  State<BranchNewEnquiries> createState() => _BranchNewEnquiriesState();
}

class _BranchNewEnquiriesState extends State<BranchNewEnquiries> {
  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminController = Provider.of<AdminWebProvider>(context, listen: false);
      if (adminController.fromEnquiryDate == null || adminController.toEnquiryDate == null) {
        final now = DateTime.now();
        adminController.fromEnquiryDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
        adminController.toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      }
    });
  }

  String _getDateDisplayText(AdminWebProvider adminController) {
    if (adminController.fromEnquiryDate != null && adminController.toEnquiryDate != null) {
      final fromStr = DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!);
      final toStr = DateFormat('dd/MM/yyyy').format(adminController.toEnquiryDate!);
      if (fromStr == toStr) {
        return fromStr;
      } else {
        return '$fromStr - $toStr';
      }
    } else if (adminController.fromEnquiryDate != null) {
      return DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!);
    }
    return "Select Date Range";
  }

  Future<void> _selectDate(BuildContext context, AdminWebProvider adminController) async {
    PickerDateRange? pickedRange = (adminController.fromEnquiryDate != null &&
            adminController.toEnquiryDate != null)
        ? PickerDateRange(adminController.fromEnquiryDate, adminController.toEnquiryDate)
        : null;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                "Select Date Range",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SizedBox(
                width: 350,
                height: 350,
                child: SfDateRangePicker(
                  headerStyle: DateRangePickerHeaderStyle(
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  monthCellStyle: DateRangePickerMonthCellStyle(
                    blackoutDateTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    disabledDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    leadingDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    weekendTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    todayTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    trailingDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    specialDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  rangeSelectionColor: blue3F9D.withOpacity(0.1),
                  todayHighlightColor: blue3F9D,
                  selectionColor: blue3F9D,
                  startRangeSelectionColor: blue3F9D,
                  endRangeSelectionColor: blue3F9D,
                  rangeTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedRange: pickedRange ??
                      PickerDateRange(
                        adminController.fromEnquiryDate ?? DateTime.now(),
                        adminController.toEnquiryDate ?? DateTime.now(),
                      ),
                  minDate: DateTime(2020),
                  onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                    if (args.value is PickerDateRange) {
                      setDialogState(() {
                        pickedRange = args.value as PickerDateRange;
                      });
                    }
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (pickedRange != null && pickedRange!.startDate != null) {
                      final start = DateTime(
                        pickedRange!.startDate!.year,
                        pickedRange!.startDate!.month,
                        pickedRange!.startDate!.day,
                        0,
                        0,
                        0,
                      );
                      final endDate = pickedRange!.endDate ?? pickedRange!.startDate!;
                      final end = DateTime(
                        endDate.year,
                        endDate.month,
                        endDate.day,
                        23,
                        59,
                        59,
                        999,
                      );
                      Navigator.pop(dialogContext);

                      adminController.fromEnquiryDate = start;
                      adminController.toEnquiryDate = end;

                      await adminController.fetchSavedEnquiriesForRegionAndRoute(
                        widget.regionID,
                        widget.routeNo,
                        start,
                        end,
                        pageIndex: 0,
                        pageSize: 100,
                        isNewQuery: true,
                      );
                    }
                  },
                  child: const Text(
                    "Apply",
                    style: TextStyle(color: blue3F9D, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.1),
                    offset: const Offset(0, 10),
                    blurRadius: 10,
                    spreadRadius: -10,
                  ),
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.2),
                    offset: const Offset(0, 20),
                    blurRadius: 20,
                    spreadRadius: -20,
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () {
                            finish(context);
                          },
                          icon: const Icon(Icons.arrow_back_ios),
                        ),
                        const SizedBox(width: 20),
                        Text_Widget(
                          text: 'New Enquiry',
                          fontSize: 22,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x1A000000),
                            offset: Offset(1, 4),
                            blurRadius: 15,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          SizedBox(
                            height: 60,
                            child: Row(
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 210,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              border: Border.all(color: grey9B9B),
                                              borderRadius: BorderRadius.circular(30),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x1A000000),
                                                  offset: Offset(0, 4),
                                                  blurRadius: 10,
                                                  spreadRadius: -2,
                                                ),
                                                BoxShadow(
                                                  color: Color(0x33000000),
                                                  offset: Offset(0, 4),
                                                  blurRadius: 10,
                                                  spreadRadius: -2,
                                                ),
                                              ],
                                            ),
                                            child: TextField(
                                              controller: adminController.searchController,
                                              decoration: InputDecoration(
                                                contentPadding:
                                                    const EdgeInsets.symmetric(vertical: 15),
                                                hintText: "Search here",
                                                hintStyle: TextStyle(
                                                    color: grey5454,
                                                    fontSize: 16,
                                                    fontWeight: wt400),
                                                border: InputBorder.none,
                                                prefixIcon:
                                                    const Icon(Icons.search, color: black1111),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Enquiry By Dropdown
                                          SizedBox(
                                            width: 210,
                                            height: 50,
                                            child: CustomDropdownWidget(
                                              title: '',
                                              showTitle: false,
                                              borderColor: grey9B9B,
                                              borderRadius: 30,
                                              width: 250,
                                              label: 'Enquiry By',
                                              textColor: grey5454,
                                              fontSize: 16,
                                              fontWeight: wt400,
                                              selectedValue: adminController.selectedEnquiryBy,
                                              onChanged: (val) async {
                                                adminController.setSelectedEnquiryBy(val);
                                                await adminController.fetchExecutivesByRegionRoute(
                                                  widget.regionID,
                                                  val!,
                                                  widget.routeNo,
                                                );
                                              },
                                              items: const [
                                                'Sales Executive',
                                                'Customer Care',
                                                'Salesman',
                                              ],
                                              showShadow: true,
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Executive Name Dropdown
                                          SizedBox(
                                            width: 210,
                                            height: 50,
                                            child: CustomDropdownWidget(
                                              title: '',
                                              showTitle: false,
                                              borderColor: grey9B9B,
                                              borderRadius: 30,
                                              width: 250,
                                              label: 'Search Executive Name',
                                              textColor: grey5454,
                                              fontSize: 16,
                                              fontWeight: wt400,
                                              selectedValue: adminController.selectedExecutive,
                                              onChanged: (val) =>
                                                  adminController.setSelectedExecutive(val),
                                              items: adminController.executiveList.isEmpty
                                                  ? ['No staff found']
                                                  : adminController.executiveList,
                                              showShadow: true,
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Calendar Date Filter Button
                                          InkWell(
                                            onTap: () => _selectDate(context, adminController),
                                            borderRadius: BorderRadius.circular(30),
                                            child: Container(
                                              height: 50,
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 12, horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                border: Border.all(color: grey9B9B),
                                                borderRadius: BorderRadius.circular(30),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color(0x1A000000),
                                                    offset: Offset(0, 4),
                                                    blurRadius: 10,
                                                    spreadRadius: -2,
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.calendar_month,
                                                    color: grey5454,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    _getDateDisplayText(adminController),
                                                    style: GoogleFonts.poppins(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),

                                // Search Button
                                Consumer<AdminWebProvider>(
                                  builder: (context1, adWebPro, _) {
                                    return GestureDetector(
                                      onTap: () {
                                        adWebPro.fetchInitialEnquiriesAlgolia(
                                          queryText: adWebPro.searchController.text,
                                          fromDate: adWebPro.fromEnquiryDate ??
                                              DateTime.now().subtract(Duration(
                                                  hours: DateTime.now().hour,
                                                  minutes: DateTime.now().minute,
                                                  seconds: DateTime.now().second)),
                                          toDate: adWebPro.toEnquiryDate ?? DateTime.now(),
                                          regionQuery: adWebPro.selectedCityRegion,
                                          routeQuery: adWebPro.selectedRoute,
                                          addedByType:
                                              adWebPro.selectedEnquiryBy.toString().toLowerCase(),
                                          statusQuery: 'SAVED',
                                          salesExecutive: adWebPro.selectedExecutive,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 15),
                                        decoration: BoxDecoration(
                                          color: blue3F9D,
                                          borderRadius: BorderRadius.circular(27),
                                        ),
                                        child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.search, color: whiteFFFF),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 15),

                                // Refresh Button
                                Consumer<AdminProvider>(
                                  builder: (context3, adPro, _) {
                                    return InkWell(
                                      onTap: () {
                                        final now = DateTime.now();
                                        adminController.fromEnquiryDate =
                                            DateTime(now.year, now.month, now.day, 0, 0, 0);
                                        adminController.toEnquiryDate =
                                            DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                        adminController.refreshRouteWise(
                                            widget.regionID, widget.routeNo, widget.regionName);
                                      },
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          border: Border.all(color: grey),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.replay,
                                            size: 30,
                                            color: black0000,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 15),

                                // Download Button
                                InkWell(
                                  onTap: () {
                                    adminController.downloadFilteredEnquiriesAsExcel();
                                  },
                                  child: Container(
                                    height: 50,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0xFF333333),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/web/images/excel icon.png",
                                          width: 35,
                                          height: 35,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<AdminWebProvider>(
                      builder: (context2, adWebPro, _) {
                        return Expanded(
                          child: allContent(context, adWebPro.selectedCityRegion),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT3,
          Consumer<AdminWebProvider>(
            builder: (context, adWebPro, _) {
              return adWebPro.filteradminEnquiriesList.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _buildPagination(context),
                    )
                  : const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController = Provider.of<AdminWebProvider>(context, listen: false);
        final int totalItems = adminController.enquiryDocCount ?? 0;
        final int itemsPerPage = adminController.enquiryPageSize ?? 10;
        final int totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
        final int currentPageIndex = adminController.enquiryCurrentPageIndex ?? 0;
        final int currentPageNumber = currentPageIndex + 1;

        return Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPageButton(
                  icon: Icons.chevron_left,
                  onPressed: currentPageIndex > 0
                      ? () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            widget.regionID,
                            widget.routeNo,
                            adminController.fromEnquiryDate ??
                                DateTime.now().subtract(Duration(
                                  hours: DateTime.now().hour,
                                  minutes: DateTime.now().minute,
                                  seconds: DateTime.now().second,
                                )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: currentPageIndex - 1,
                          );
                        }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                  (index) {
                    int startPage = currentPageNumber > 3 ? currentPageNumber - 2 : 1;
                    if (startPage + 4 > totalPages) {
                      startPage = (totalPages - 4).clamp(1, totalPages);
                    }
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPageNumber,
                      onPressed: () {
                        adminController.fetchSavedEnquiriesForRegionAndRoute(
                          widget.regionID,
                          widget.routeNo,
                          adminController.fromEnquiryDate ??
                              DateTime.now().subtract(Duration(
                                hours: DateTime.now().hour,
                                minutes: DateTime.now().minute,
                                seconds: DateTime.now().second,
                              )),
                          adminController.toEnquiryDate ?? DateTime.now(),
                          pageIndex: pageNumber - 1,
                        );
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPageIndex < totalPages - 1
                      ? () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            widget.regionID,
                            widget.routeNo,
                            adminController.fromEnquiryDate ??
                                DateTime.now().subtract(Duration(
                                  hours: DateTime.now().hour,
                                  minutes: DateTime.now().minute,
                                  seconds: DateTime.now().second,
                                )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: currentPageIndex + 1,
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? blue3F9D : whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text_Widget(
                    text: text,
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                    color: isSelected ? whiteFFFF : black1111,
                  )
                : Icon(
                    icon,
                    color: isSelected ? whiteFFFF : black1111,
                    size: 24,
                  ),
          ),
        ),
      ),
    );
  }
}

class BranchNewEnquiriesGM extends StatefulWidget {
  final String routeNo, regionID, regionName;
  const BranchNewEnquiriesGM({
    super.key,
    required this.routeNo,
    required this.regionID,
    required this.regionName,
  });

  @override
  State<BranchNewEnquiriesGM> createState() => _BranchNewEnquiriesGMState();
}

class _BranchNewEnquiriesGMState extends State<BranchNewEnquiriesGM> {
  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminController = Provider.of<AdminWebProvider>(context, listen: false);
      if (adminController.fromEnquiryDate == null || adminController.toEnquiryDate == null) {
        final now = DateTime.now();
        adminController.fromEnquiryDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
        adminController.toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      }
    });
  }

  String _getDateDisplayText(AdminWebProvider adminController) {
    if (adminController.fromEnquiryDate != null && adminController.toEnquiryDate != null) {
      final fromStr = DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!);
      final toStr = DateFormat('dd/MM/yyyy').format(adminController.toEnquiryDate!);
      if (fromStr == toStr) {
        return fromStr;
      } else {
        return '$fromStr - $toStr';
      }
    } else if (adminController.fromEnquiryDate != null) {
      return DateFormat('dd/MM/yyyy').format(adminController.fromEnquiryDate!);
    }
    return "Select Date Range";
  }

  Future<void> _selectDate(BuildContext context, AdminWebProvider adminController) async {
    PickerDateRange? pickedRange = (adminController.fromEnquiryDate != null &&
            adminController.toEnquiryDate != null)
        ? PickerDateRange(adminController.fromEnquiryDate, adminController.toEnquiryDate)
        : null;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                "Select Date Range",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SizedBox(
                width: 350,
                height: 350,
                child: SfDateRangePicker(
                  headerStyle: DateRangePickerHeaderStyle(
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  monthCellStyle: DateRangePickerMonthCellStyle(
                    blackoutDateTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    disabledDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    leadingDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    weekendTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    todayTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    trailingDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    specialDatesTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  rangeSelectionColor: blue3F9D.withOpacity(0.1),
                  todayHighlightColor: blue3F9D,
                  selectionColor: blue3F9D,
                  startRangeSelectionColor: blue3F9D,
                  endRangeSelectionColor: blue3F9D,
                  rangeTextStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedRange: pickedRange ??
                      PickerDateRange(
                        adminController.fromEnquiryDate ?? DateTime.now(),
                        adminController.toEnquiryDate ?? DateTime.now(),
                      ),
                  minDate: DateTime(2020),
                  onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                    if (args.value is PickerDateRange) {
                      setDialogState(() {
                        pickedRange = args.value as PickerDateRange;
                      });
                    }
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (pickedRange != null && pickedRange!.startDate != null) {
                      final start = DateTime(
                        pickedRange!.startDate!.year,
                        pickedRange!.startDate!.month,
                        pickedRange!.startDate!.day,
                        0,
                        0,
                        0,
                      );
                      final endDate = pickedRange!.endDate ?? pickedRange!.startDate!;
                      final end = DateTime(
                        endDate.year,
                        endDate.month,
                        endDate.day,
                        23,
                        59,
                        59,
                        999,
                      );
                      Navigator.pop(dialogContext);

                      adminController.fromEnquiryDate = start;
                      adminController.toEnquiryDate = end;

                      await adminController.fetchSavedEnquiriesForRegionAndRoute(
                        widget.regionID,
                        widget.routeNo,
                        start,
                        end,
                        pageIndex: 0,
                        pageSize: 100,
                        isNewQuery: true,
                      );
                    }
                  },
                  child: const Text(
                    "Apply",
                    style: TextStyle(color: blue3F9D, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.1),
                    offset: const Offset(0, 10),
                    blurRadius: 10,
                    spreadRadius: -10,
                  ),
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.2),
                    offset: const Offset(0, 20),
                    blurRadius: 20,
                    spreadRadius: -20,
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: () {
                            finish(context);
                          },
                          icon: const Icon(Icons.arrow_back_ios),
                        ),
                        const SizedBox(width: 20),
                        Text_Widget(
                          text: 'New Enquiry',
                          fontSize: 22,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x1A000000),
                            offset: Offset(1, 4),
                            blurRadius: 15,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          SizedBox(
                            height: 60,
                            child: Row(
                              children: [
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 210,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              border: Border.all(color: grey9B9B),
                                              borderRadius: BorderRadius.circular(30),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x1A000000),
                                                  offset: Offset(0, 4),
                                                  blurRadius: 10,
                                                  spreadRadius: -2,
                                                ),
                                                BoxShadow(
                                                  color: Color(0x33000000),
                                                  offset: Offset(0, 4),
                                                  blurRadius: 10,
                                                  spreadRadius: -2,
                                                ),
                                              ],
                                            ),
                                            child: TextField(
                                              controller: adminController.searchController,
                                              decoration: InputDecoration(
                                                contentPadding:
                                                    const EdgeInsets.symmetric(vertical: 15),
                                                hintText: "Search here",
                                                hintStyle: TextStyle(
                                                    color: grey5454,
                                                    fontSize: 16,
                                                    fontWeight: wt400),
                                                border: InputBorder.none,
                                                prefixIcon:
                                                    const Icon(Icons.search, color: black1111),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Enquiry By Dropdown
                                          SizedBox(
                                            width: 210,
                                            height: 50,
                                            child: CustomDropdownWidget(
                                              title: '',
                                              showTitle: false,
                                              borderColor: grey9B9B,
                                              borderRadius: 30,
                                              width: 250,
                                              label: 'Enquiry By',
                                              textColor: grey5454,
                                              fontSize: 16,
                                              fontWeight: wt400,
                                              selectedValue: adminController.selectedEnquiryBy,
                                              onChanged: (val) async {
                                                adminController.setSelectedEnquiryBy(val);
                                                await adminController.fetchExecutivesByRegionRoute(
                                                  widget.regionID,
                                                  val!,
                                                  widget.routeNo,
                                                );
                                              },
                                              items: const [
                                                'Sales Executive',
                                                'Customer Care',
                                                'Salesman',
                                              ],
                                              showShadow: true,
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Executive Name Dropdown
                                          SizedBox(
                                            width: 210,
                                            height: 50,
                                            child: CustomDropdownWidget(
                                              title: '',
                                              showTitle: false,
                                              borderColor: grey9B9B,
                                              borderRadius: 30,
                                              width: 250,
                                              label: 'Search Executive Name',
                                              textColor: grey5454,
                                              fontSize: 16,
                                              fontWeight: wt400,
                                              selectedValue: adminController.selectedExecutive,
                                              onChanged: (val) =>
                                                  adminController.setSelectedExecutive(val),
                                              items: adminController.executiveList.isEmpty
                                                  ? ['No staff found']
                                                  : adminController.executiveList,
                                              showShadow: true,
                                            ),
                                          ),
                                          const SizedBox(width: 10),

                                          // Calendar Date Filter Button
                                          InkWell(
                                            onTap: () => _selectDate(context, adminController),
                                            borderRadius: BorderRadius.circular(30),
                                            child: Container(
                                              height: 50,
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 12, horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                border: Border.all(color: grey9B9B),
                                                borderRadius: BorderRadius.circular(30),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color(0x1A000000),
                                                    offset: Offset(0, 4),
                                                    blurRadius: 10,
                                                    spreadRadius: -2,
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.calendar_month,
                                                    color: grey5454,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    _getDateDisplayText(adminController),
                                                    style: GoogleFonts.poppins(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),

                                // Search Button
                                Consumer<AdminWebProvider>(
                                  builder: (context1, adWebPro, _) {
                                    return GestureDetector(
                                      onTap: () {
                                        final cleanAddedByType =
                                            adWebPro.selectedEnquiryBy?.toString().toLowerCase();
                                        final isValidAddedByType = cleanAddedByType != null &&
                                            cleanAddedByType.isNotEmpty &&
                                            cleanAddedByType != "null";
                                        adWebPro.fetchInitialEnquiriesAlgoliaGM(
                                          queryText: adWebPro.searchController.text,
                                          fromDate: adWebPro.fromEnquiryDate ??
                                              DateTime.now().subtract(Duration(
                                                  hours: DateTime.now().hour,
                                                  minutes: DateTime.now().minute,
                                                  seconds: DateTime.now().second)),
                                          toDate: adWebPro.toEnquiryDate ?? DateTime.now(),
                                          regionQuery: adWebPro.selectedCityRegion,
                                          routeQuery: adWebPro.selectedRoute,
                                          addedByType:
                                              isValidAddedByType ? cleanAddedByType : null,
                                          statusQuery: 'SAVED',
                                          salesExecutive: adWebPro.selectedExecutive,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 15),
                                        decoration: BoxDecoration(
                                          color: blue3F9D,
                                          borderRadius: BorderRadius.circular(27),
                                        ),
                                        child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.search, color: whiteFFFF),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 15),

                                // Refresh Button
                                Consumer<AdminProvider>(
                                  builder: (context3, adPro, _) {
                                    return InkWell(
                                      onTap: () {
                                        final now = DateTime.now();
                                        adminController.fromEnquiryDate =
                                            DateTime(now.year, now.month, now.day, 0, 0, 0);
                                        adminController.toEnquiryDate =
                                            DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                        adminController.refreshRouteWiseGM(
                                            widget.routeNo, widget.regionID, widget.regionName);
                                      },
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          border: Border.all(color: grey),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.replay,
                                            size: 30,
                                            color: black0000,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 15),

                                // Download Button
                                InkWell(
                                  onTap: () {
                                    adminController.downloadFilteredEnquiriesAsExcel();
                                  },
                                  child: Container(
                                    height: 50,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width / 106.6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0xFF333333),
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -2,
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/web/images/excel icon.png",
                                          width: 35,
                                          height: 35,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<AdminWebProvider>(
                      builder: (context2, adWebPro, _) {
                        return Expanded(
                          child: allContent(context, adWebPro.selectedCityRegion),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT3,
          Consumer<AdminWebProvider>(
            builder: (context, adWebPro, _) {
              return adWebPro.filteradminEnquiriesList.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _buildPagination(context),
                    )
                  : const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController = Provider.of<AdminWebProvider>(context, listen: false);
        final int totalItems = adminController.enquiryDocCount ?? 0;
        final int itemsPerPage = adminController.enquiryPageSize ?? 10;
        final int totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
        final int currentPageIndex = adminController.enquiryCurrentPageIndex ?? 0;
        final int currentPageNumber = currentPageIndex + 1;

        return Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPageButton(
                  icon: Icons.chevron_left,
                  onPressed: currentPageIndex > 0
                      ? () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            widget.regionID,
                            widget.routeNo,
                            adminController.fromEnquiryDate ??
                                DateTime.now().subtract(Duration(
                                  hours: DateTime.now().hour,
                                  minutes: DateTime.now().minute,
                                  seconds: DateTime.now().second,
                                )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: currentPageIndex - 1,
                          );
                        }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                  (index) {
                    int startPage = currentPageNumber > 3 ? currentPageNumber - 2 : 1;
                    if (startPage + 4 > totalPages) {
                      startPage = (totalPages - 4).clamp(1, totalPages);
                    }
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPageNumber,
                      onPressed: () {
                        adminController.fetchSavedEnquiriesForRegionAndRoute(
                          widget.regionID,
                          widget.routeNo,
                          adminController.fromEnquiryDate ??
                              DateTime.now().subtract(Duration(
                                hours: DateTime.now().hour,
                                minutes: DateTime.now().minute,
                                seconds: DateTime.now().second,
                              )),
                          adminController.toEnquiryDate ?? DateTime.now(),
                          pageIndex: pageNumber - 1,
                        );
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPageIndex < totalPages - 1
                      ? () {
                          adminController.fetchSavedEnquiriesForRegionAndRoute(
                            widget.regionID,
                            widget.routeNo,
                            adminController.fromEnquiryDate ??
                                DateTime.now().subtract(Duration(
                                  hours: DateTime.now().hour,
                                  minutes: DateTime.now().minute,
                                  seconds: DateTime.now().second,
                                )),
                            adminController.toEnquiryDate ?? DateTime.now(),
                            pageIndex: currentPageIndex + 1,
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? blue3F9D : whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text_Widget(
                    text: text,
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                    color: isSelected ? whiteFFFF : black1111,
                  )
                : Icon(
                    icon,
                    color: isSelected ? whiteFFFF : black1111,
                    size: 24,
                  ),
          ),
        ),
      ),
    );
  }
}
