import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/models/performance_report_model.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

const TextStyle _headerStyle = TextStyle(
  color: black1111,
  fontSize: 14,
  fontWeight: FontWeight.w600,
);

const TextStyle _cellStyle = TextStyle(
  color: Color(0xFF545454),
  fontSize: 14,
  fontWeight: FontWeight.w600,
);

/// Top Header with Title, Breadcrumbs, Sidebar Toggle, and Current Date Badge
class PerformanceReportHeader extends StatelessWidget {
  final bool isSidebarVisible;
  final VoidCallback onToggleSidebar;

  const PerformanceReportHeader({
    super.key,
    required this.isSidebarVisible,
    required this.onToggleSidebar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isSidebarVisible)
            Container(
              height: 38,
              width: 38,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: whiteF4F5,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: InkWell(
                  onTap: onToggleSidebar,
                  child: Image.asset('assets/web/arrow-right-double.png', scale: 4),
                ),
              ),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: "Performance Report",
                fontSize: 22,
                fontweight: wt600,
                color: Colors.black87,
              ),
              const SizedBox(height: 2),
              Text(
                "Reports > Staff Performance Analytics & Overview",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: blue3F9D.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: blue3F9D),
                const SizedBox(width: 6),
                Text(
                  "Today: ${DateFormat('dd MMM yyyy').format(DateTime.now())}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Date Range Picker Field & Modal Dialog
class PerformanceDateRangePickerField extends StatelessWidget {
  final DateTime? fromDate;
  final DateTime? toDate;
  final VoidCallback onTap;

  const PerformanceDateRangePickerField({
    super.key,
    required this.fromDate,
    required this.toDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 230,
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color(0xFFD1D5DB)),
        ),
        child: Row(
          children: [
            const Icon(Icons.date_range_outlined, size: 18, color: Color(0xFF6B7280)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                fromDate != null && toDate != null
                    ? '${DateFormat('dd/MM/yyyy').format(fromDate!)} - ${DateFormat('dd/MM/yyyy').format(toDate!)}'
                    : 'Select Date Range',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: fromDate != null ? Colors.black87 : const Color(0xFF9CA3AF),
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.arrow_drop_down, color: Color(0xFF6B7280)),
          ],
        ),
      ),
    );
  }
}

/// Opens the SfDateRangePicker Dialog
void showPerformanceDateRangeDialog({
  required BuildContext context,
  required DateTime? initialFromDate,
  required DateTime? initialToDate,
  required void Function(DateTime? start, DateTime? end) onDateRangeSelected,
}) {
  DateTime? selectedStart = initialFromDate;
  DateTime? selectedEnd = initialToDate;

  showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Container(
              width: 420,
              height: 480,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select Date Range",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const Divider(),
                  Expanded(
                    child: SfDateRangePicker(
                      selectionMode: DateRangePickerSelectionMode.range,
                      initialSelectedRange: selectedStart != null && selectedEnd != null
                          ? PickerDateRange(selectedStart, selectedEnd)
                          : null,
                      headerStyle: const DateRangePickerHeaderStyle(
                        textAlign: TextAlign.center,
                        textStyle: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      monthViewSettings: const DateRangePickerMonthViewSettings(firstDayOfWeek: 1),
                      onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                        if (args.value is PickerDateRange) {
                          setDialogState(() {
                            selectedStart = args.value.startDate;
                            selectedEnd = args.value.endDate ?? args.value.startDate;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          onDateRangeSelected(null, null);
                          Navigator.pop(ctx);
                        },
                        child: Text(
                          "Clear",
                          style: GoogleFonts.poppins(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        ),
                        onPressed: () {
                          onDateRangeSelected(selectedStart, selectedEnd);
                          Navigator.pop(ctx);
                        },
                        child: Text(
                          "Apply",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

/// Custom Pill-Shaped Dropdown
class PerformanceCustomDropdown extends StatelessWidget {
  final double width;
  final String value;
  final List<String> options;
  final String hint;
  final IconData icon;
  final ValueChanged<String?> onChanged;

  const PerformanceCustomDropdown({
    super.key,
    required this.width,
    required this.value,
    required this.options,
    required this.hint,
    required this.icon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: const Color(0xFF6B7280)),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: options.contains(value) ? value : options.first,
                isExpanded: true,
                icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF6B7280)),
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                dropdownColor: Colors.white,
                borderRadius: BorderRadius.circular(16),
                items: options.map((String opt) {
                  return DropdownMenuItem<String>(
                    value: opt,
                    child: Text(
                      opt,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(fontSize: 13, color: Colors.black87),
                    ),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Data Table for Performance Report Matching DSR Cancelled Report Screen Design
class PerformanceReportTable extends StatelessWidget {
  final List<PerformanceReportModel> data;

  const PerformanceReportTable({super.key, required this.data});

  static const List<String> columns = [
    'SL',
    'Region',
    'Route',
    'Staff Type',
    'Staff Name',
    'Added by Staff or Reference',
    'Added by Company',
    'Coupon Customer Count',
  ];

  static const List<double> colWidths = [
    60,  // SL
    150, // Region
    140, // Route
    170, // Staff Type
    200, // Staff Name
    230, // Added by Staff or Reference
    170, // Added by Company
    190, // Coupon Customer Count
  ];

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right: const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),

              // Data Rows
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    final rowColor = index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final List<String> cellValues = [
                      '${index + 1}',
                      item.region,
                      item.route,
                      item.staffType,
                      item.staffName,
                      NumberFormat('#,###').format(item.addedByStaffOrReference),
                      NumberFormat('#,###').format(item.addedByCompany),
                      NumberFormat('#,###').format(item.couponCustomerCount),
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(cellValues.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(color: Colors.white, width: 1.5),
                                left: colIndex == 0
                                    ? const BorderSide(color: Colors.white, width: 1.5)
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              cellValues[colIndex],
                              style: _cellStyle,
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pagination Controls Footer
class PerformancePaginationFooter extends StatelessWidget {
  final int totalEntries;
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  const PerformancePaginationFooter({
    super.key,
    required this.totalEntries,
    required this.currentPage,
    this.totalPages = 3,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Showing 1 to $totalEntries of $totalEntries entries",
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
                icon: const Icon(Icons.arrow_back_ios, size: 15),
                splashRadius: 18,
              ),
              ...List.generate(totalPages, (i) {
                final pageNum = i + 1;
                final isSelected = currentPage == pageNum;
                return GestureDetector(
                  onTap: () => onPageChanged(pageNum),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? blue3F9D : Colors.grey[200],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      "$pageNum",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                );
              }),
              IconButton(
                onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
                icon: const Icon(Icons.arrow_forward_ios, size: 15),
                splashRadius: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
