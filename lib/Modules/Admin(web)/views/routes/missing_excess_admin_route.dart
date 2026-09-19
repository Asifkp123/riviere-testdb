import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';

/// Missing / excess for one route — uses [AdminProvider] fetch (not Sales Manager).
class MissingExcessAdminRouteScreen extends StatelessWidget {
  final String regionId;
  final String routeNumber;

  const MissingExcessAdminRouteScreen({
    super.key,
    required this.regionId,
    required this.routeNumber,
  });

  void _loadCategory(BuildContext context, String category,
      {DateTime? fromDate, DateTime? toDate}) {
    final day = DateTime.now();
    final firstDate = fromDate != null
        ? DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0)
        : DateTime(day.year, day.month, day.day, 0, 0, 0);
    final endDate = toDate != null
        ? DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999)
        : DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
    final admin = context.read<AdminProvider>();
    admin.fetchMissingProductsAdmin(firstDate, endDate, regionId, routeNumber);
    admin.fetchExcessProductsAdmin(firstDate, endDate, regionId, routeNumber);
  }

  Future<void> _showDateRangePickerDialog(
      BuildContext context, AdminProvider admin) async {
    PickerDateRange? pickedRange = admin.selectedFromDateMA != null &&
            admin.selectedToDateMA != null
        ? PickerDateRange(
            admin.selectedFromDateMA!,
            admin.selectedToDateMA!,
          )
        : null;

    bool isManual = false;
    final DateFormat dFormat = DateFormat('dd/MM/yyyy');
    final TextEditingController startController = TextEditingController(
      text: admin.selectedFromDateMA != null
          ? dFormat.format(admin.selectedFromDateMA!)
          : "",
    );
    final TextEditingController endController = TextEditingController(
      text: admin.selectedToDateMA != null
          ? dFormat.format(admin.selectedToDateMA!)
          : "",
    );

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isManual ? "Enter Dates" : "Select Date Range",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isManual ? Icons.calendar_today : Icons.edit,
                      color: blue3F9D,
                    ),
                    onPressed: () {
                      setState(() {
                        isManual = !isManual;
                      });
                    },
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                height: 350,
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
                              DateInputFormatter(),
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
                              DateInputFormatter(),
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
                        initialSelectedRange: pickedRange ??
                            (admin.selectedFromDateMA != null
                                ? PickerDateRange(
                                    admin.selectedFromDateMA!,
                                    admin.selectedToDateMA ??
                                        admin.selectedFromDateMA!,
                                  )
                                : null),
                        minDate: DateTime(2020),
                        maxDate: DateTime.now(),
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          if (args.value is PickerDateRange) {
                            setState(() {
                              pickedRange = args.value;
                            });
                          }
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    admin.adminFromDateMA(null);
                    admin.adminToDateMA(null);
                    _loadCategory(
                        context, admin.selectedRouteCategoryForMissingOrExcessAdjust);
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Clear",
                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(color: blue3F9D),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    DateTime? start;
                    DateTime? end;

                    if (isManual) {
                      try {
                        List<String> d1 = startController.text.split('/');
                        List<String> d2 = endController.text.split('/');
                        start = DateTime(
                          int.parse(d1[2]),
                          int.parse(d1[1]),
                          int.parse(d1[0]),
                          0,
                          0,
                          0,
                        );
                        end = DateTime(
                          int.parse(d2[2]),
                          int.parse(d2[1]),
                          int.parse(d2[0]),
                          23,
                          59,
                          59,
                          999,
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Invalid date format! Use DD/MM/YYYY"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    } else if (pickedRange != null &&
                        pickedRange!.startDate != null) {
                      final s = pickedRange!.startDate!;
                      final e = pickedRange!.endDate ?? s;
                      start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                      end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                    }

                    if (start != null && end != null) {
                      if (start.isAfter(end)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Start date cannot be after end date"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      admin.adminFromDateMA(start);
                      admin.adminToDateMA(end);
                      _loadCategory(
                        context,
                        admin.selectedRouteCategoryForMissingOrExcessAdjust,
                        fromDate: start,
                        toDate: end,
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    "OK",
                    style: GoogleFonts.poppins(
                        color: blue3F9D, fontWeight: FontWeight.bold),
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
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Missing / Excess Adjustments',
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () => back(context),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AdminProvider>(builder: (context, admin, _) {
          final selected = admin.selectedRouteCategoryForMissingOrExcessAdjust;
          return Column(
            children: [
              // Toggle + Date filter in one row
              Row(
                children: [
                  // Toggle switch - takes up available space
                  Expanded(
                    child: CustomToggleSwitchForRoute(
                      selectedContainerColor: blue8ED0,
                      categories: const ['Missing', 'Excess'],
                      selectedCategory: selected,
                      onCategorySelected: (category) {
                        admin
                            .setRouteCategoryForMissingOrExcessAdjust(category);
                        _loadCategory(context, category,
                            fromDate: admin.selectedFromDateMA,
                            toDate: admin.selectedToDateMA);
                      },
                      onToggleIndexChanged: (_) {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Date filter field that shows selected date range or "Select Date Range"
                  InkWell(
                    onTap: () => _showDateRangePickerDialog(context, admin),
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: whiteEBEB),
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
                            admin.selectedFromDateMA != null &&
                                    admin.selectedToDateMA != null
                                ? "${DateFormat('dd/MM/yyyy').format(admin.selectedFromDateMA!)} - ${DateFormat('dd/MM/yyyy').format(admin.selectedToDateMA!)}"
                                : (admin.selectedFromDateMA != null
                                    ? DateFormat('dd/MM/yyyy')
                                        .format(admin.selectedFromDateMA!)
                                    : "Select Date Range"),
                            style: GoogleFonts.poppins(
                              color: admin.selectedFromDateMA != null
                                  ? black0000
                                  : grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (admin.selectedFromDateMA != null ||
                      admin.selectedToDateMA != null) ...[
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        admin.adminFromDateMA(null);
                        admin.adminToDateMA(null);
                        _loadCategory(context, selected);
                      },
                      child: Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.red.withOpacity(0.2)),
                        ),
                        child: Icon(Icons.close,
                            color: Colors.red.shade400, size: 20),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: selected == "Missing"
                    ? _missingViewScreen(context)
                    : _excessViewScreen(context),
              ),
            ],
          );
        }),
      ),
    );
  }
}

Widget _missingViewScreen(BuildContext context) {
  var isWeb = MediaQuery.of(context).size.width > 600;
  var outputDateFormat = DateFormat('dd-MM-yyyy');

  return Consumer<AdminProvider>(builder: (context, adminPro, child) {
    if (adminPro.missingProductsListAdmin.isEmpty) {
      return const Center(
        child: Text_Widget(
          text: "No Data found",
          fontSize: 14,
          fontweight: FontWeight.w500,
          color: Colors.black,
        ),
      );
    }

    return ListView.builder(
      itemCount: adminPro.missingProductsListAdmin.length,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        var item = adminPro.missingProductsListAdmin[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: EdgeInsets.all(isWeb ? 18 : 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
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
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFF1F1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: redFF3B30,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Missing Adjustment",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 14 : 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          outputDateFormat.format(item.addedDate),
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Divider(
                  height: 0.04,
                  color: const Color(0xFF9B9B9B).withOpacity(0.4),
                ),
                const SizedBox(height: 10),
                // Column headers
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Product",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          "Qty",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Amount",
                          textAlign: TextAlign.right,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: item.productsList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index2) {
                    ProductsForSalesManagerModel item2 =
                        item.productsList[index2];
                    double lineAmount = item2.quantity != 0
                        ? item2.quantity * item2.price
                        : 0.0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue8ED0,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    item2.productName,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb ? 14 : 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              "${item2.quantity}",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "${lineAmount.toStringAsFixed(2)} AED",
                              textAlign: TextAlign.right,
                              style: GoogleFonts.poppins(
                                color: redFF3B30,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  });
}

Widget _excessViewScreen(BuildContext context) {
  var isWeb = MediaQuery.of(context).size.width > 600;
  var outputDateFormat = DateFormat('dd-MM-yyyy');

  return Consumer<AdminProvider>(builder: (context, adminPro, child) {
    if (adminPro.excessProductsListAdmin.isEmpty) {
      return const Center(
        child: Text_Widget(
          text: "No Data found",
          fontSize: 14,
          fontweight: FontWeight.w500,
          color: Colors.black,
        ),
      );
    }

    return ListView.builder(
      itemCount: adminPro.excessProductsListAdmin.length,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        var item = adminPro.excessProductsListAdmin[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: EdgeInsets.all(isWeb ? 18 : 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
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
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.inventory_2_outlined,
                        color: Colors.orange,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Excess Adjustment",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 14 : 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          outputDateFormat.format(item.addedDate),
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Divider(
                  height: 0.04,
                  color: const Color(0xFF9B9B9B).withOpacity(0.4),
                ),
                const SizedBox(height: 10),
                // Column headers
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Product",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          "Qty",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Amount",
                          textAlign: TextAlign.right,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: item.productsList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index2) {
                    ProductsForSalesManagerModel item2 =
                        item.productsList[index2];
                    double lineAmount = item2.quantity != 0
                        ? item2.quantity * item2.price
                        : 0.0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.orange,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    item2.productName,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb ? 14 : 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              "${item2.quantity}",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "${lineAmount.toStringAsFixed(2)} AED",
                              textAlign: TextAlign.right,
                              style: GoogleFonts.poppins(
                                color: Colors.orange.shade700,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  });
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll('/', '');
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }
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
