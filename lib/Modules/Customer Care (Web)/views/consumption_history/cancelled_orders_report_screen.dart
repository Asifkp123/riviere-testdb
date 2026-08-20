import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../modalClass/Ticket.dart';

class CancelledOrdersReportScreen extends StatefulWidget {
  final String customerId;

  const CancelledOrdersReportScreen({
    super.key,
    required this.customerId,
  });

  @override
  State<CancelledOrdersReportScreen> createState() =>
      _CancelledOrdersReportScreenState();
}

class _CancelledOrdersReportScreenState
    extends State<CancelledOrdersReportScreen> {
  DateTime? _fromDate;
  DateTime? _toDate;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<CustomerCareWebMainProvider>();
      provider.fetchCancelledOrdersReport(widget.customerId);
    });
  }

  void _showDateRangePicker() {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        bool isManual = false;
        final startController = TextEditingController(
          text: _fromDate != null
              ? "${_fromDate!.day.toString().padLeft(2, '0')}/${_fromDate!.month.toString().padLeft(2, '0')}/${_fromDate!.year}"
              : "",
        );
        final endController = TextEditingController(
          text: _toDate != null
              ? "${_toDate!.day.toString().padLeft(2, '0')}/${_toDate!.month.toString().padLeft(2, '0')}/${_toDate!.year}"
              : "",
        );

        String? startError;
        String? endError;

        return StatefulBuilder(
          builder: (context, setModalState) {
            void autoFormat(TextEditingController controller, String value) {
              String digits = value.replaceAll('/', '');
              if (digits.length > 8) digits = digits.substring(0, 8);

              String formatted = '';
              for (int i = 0; i < digits.length; i++) {
                if (i == 2 || i == 4) formatted += '/';
                formatted += digits[i];
              }

              controller.value = TextEditingValue(
                text: formatted,
                selection: TextSelection.collapsed(offset: formatted.length),
              );
            }

            DateTime? parseDate(String text) {
              final parts = text.split('/');
              if (parts.length != 3) return null;
              final day = int.tryParse(parts[0]);
              final month = int.tryParse(parts[1]);
              final year = int.tryParse(parts[2]);
              if (day == null || month == null || year == null) return null;
              if (year < 1900 || year > 2100) return null;
              try {
                final date = DateTime(year, month, day);
                if (date.year == year &&
                    date.month == month &&
                    date.day == day) {
                  return date;
                }
              } catch (_) {}
              return null;
            }

            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              contentPadding: const EdgeInsets.all(16),
              content: SizedBox(
                width: 350,
                height: 480,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Select Date Range",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        TextButton.icon(
                          onPressed: () {
                            setModalState(() {
                              isManual = !isManual;
                              startError = null;
                              endError = null;
                            });
                          },
                          icon: Icon(
                            isManual
                                ? Icons.calendar_month
                                : Icons.edit_calendar,
                            size: 18,
                            color: Colors.blue,
                          ),
                          label: Text(
                            isManual ? "Pick from Calendar" : "Enter Manually",
                            style: const TextStyle(
                                color: Colors.blue, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    if (!isManual)
                      Expanded(
                        child: SfDateRangePicker(
                          backgroundColor: Colors.white,
                          selectionMode: DateRangePickerSelectionMode.range,
                          initialSelectedRange: PickerDateRange(
                            _fromDate,
                            _toDate,
                          ),
                          onSelectionChanged:
                              (DateRangePickerSelectionChangedArgs args) {
                            if (args.value is PickerDateRange) {
                              setModalState(() {
                                _fromDate = args.value.startDate;
                                _toDate =
                                    args.value.endDate ?? args.value.startDate;
                              });
                            }
                          },
                        ),
                      )
                    else
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              const Text("Start Date",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                              const SizedBox(height: 4),
                              TextField(
                                controller: startController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "DD/MM/YYYY",
                                  hintStyle:
                                      const TextStyle(color: Colors.grey),
                                  errorText: startError,
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                                onChanged: (val) =>
                                    autoFormat(startController, val),
                              ),
                              const SizedBox(height: 16),
                              const Text("End Date",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                              const SizedBox(height: 4),
                              TextField(
                                controller: endController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "DD/MM/YYYY",
                                  hintStyle:
                                      const TextStyle(color: Colors.grey),
                                  errorText: endError,
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                                onChanged: (val) =>
                                    autoFormat(endController, val),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child:
                      const Text("Cancel", style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    if (isManual) {
                      final start = parseDate(startController.text);
                      final end = parseDate(endController.text);
                      bool hasError = false;

                      if (start == null) {
                        setModalState(() =>
                            startError = "Invalid date (DD/MM/YYYY)");
                        hasError = true;
                      }
                      if (end == null) {
                        setModalState(
                            () => endError = "Invalid date (DD/MM/YYYY)");
                        hasError = true;
                      }
                      if (!hasError &&
                          start != null &&
                          end != null &&
                          end.isBefore(start)) {
                        setModalState(
                            () => endError = "End date must be after start");
                        hasError = true;
                      }
                      if (hasError) return;

                      setState(() {
                        _fromDate = start;
                        _toDate = end;
                      });
                    } else {
                      setState(() {});
                    }
                    Navigator.pop(dialogCtx);
                  },
                  child:
                      const Text("OK", style: TextStyle(color: Colors.white)),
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Top App Bar Container
            Container(
              height: height / 10,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left: Back button + Title
                  Row(
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: InkWell(
                          onTap: () => back(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text_Widget(
                        text: "Cancelled Orders Report",
                        fontSize: 15,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                      const SizedBox(width: 16),

                      // Date Filter Container
                      InkWell(
                        onTap: _showDateRangePicker,
                        child: Container(
                          height: 40,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: const Color(0xfff9B9B9B)),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month,
                                  size: 16, color: Colors.black),
                              const SizedBox(width: 8),
                              Text(
                                _fromDate != null && _toDate != null
                                    ? "${_fromDate!.day.toString().padLeft(2, '0')}/${_fromDate!.month.toString().padLeft(2, '0')}/${_fromDate!.year} - ${_toDate!.day.toString().padLeft(2, '0')}/${_toDate!.month.toString().padLeft(2, '0')}/${_toDate!.year}"
                                    : "Date",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _fromDate != null && _toDate != null
                                      ? Colors.black
                                      : grey9B9B,
                                ),
                              ),
                              if (_fromDate != null) ...[
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      _fromDate = null;
                                      _toDate = null;
                                    });
                                  },
                                  child: const Icon(Icons.close,
                                      size: 16, color: Colors.grey),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Right: Search & Reset Buttons
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, provider, child) {
                      return Row(
                        children: [
                          // Search Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () {
                              provider.fetchCancelledOrdersReport(
                                widget.customerId,
                                fromDate: _fromDate,
                                toDate: _toDate,
                              );
                            },
                            child: Container(
                              width: width / 11.5,
                              height: 35,
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(28),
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
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.search,
                                      color: whiteFFFF, size: width / 50),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: "Search",
                                    fontSize: width / 118,
                                    fontweight: wt500,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT8,

                          // Reset / Clear Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () {
                              setState(() {
                                _fromDate = null;
                                _toDate = null;
                              });
                              provider
                                  .resetCancelledOrdersFilter(widget.customerId);
                            },
                            child: Container(
                              width: width / 40,
                              height: height / 17,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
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
                              child: Icon(Icons.replay,
                                  color: whiteFFFF, size: width / 50),
                            ),
                          ),
                          sizedBoxWT8,

                          // Excel Download Button with Loading State
                          InkWell(
                            onTap: provider.isExportingCancelledOrdersExcel
                                ? null
                                : () {
                                    provider.exportCancelledOrdersReportToExcel(
                                        widget.customerId, context);
                                  },
                            child: Container(
                              height: height / 17,
                              width: width / 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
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
                              child: Center(
                                child: provider.isExportingCancelledOrdersExcel
                                    ? SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: blue3F9D,
                                        ),
                                      )
                                    : Image.asset(
                                        "assets/web/images/excel icon.png",
                                        scale: 4.5,
                                        color: Colors.black,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            sizedBoxHT16,

            // Table & Pagination Container
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context, provider, _) {
                    return Column(
                      children: [
                        // Table Header
                        Container(
                          decoration: BoxDecoration(
                            color: tableblue,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            ),
                          ),
                          height: 54,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              SizedBox(
                                width: width / 16,
                                child: Text(
                                  "SL.No",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 7,
                                child: Text(
                                  "Cancel Date & Time",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 4.5,
                                child: Text(
                                  "Cancel Reason",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width / 5.5,
                                child: Text(
                                  "Cancelled By",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "Followup Remark",
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 120,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Table Body
                        Expanded(
                          child: provider.isLoadingCancelledOrdersReport
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.blue,
                                  ),
                                )
                              : provider.paginatedCancelledOrdersReportList
                                      .isEmpty
                                  ? Center(
                                      child: Text(
                                        "No records found",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black54,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 80,
                                        ),
                                      ),
                                    )
                                  : ListView.builder(
                                      itemCount: provider
                                          .paginatedCancelledOrdersReportList
                                          .length,
                                      itemBuilder: (context, index) {
                                        final item = provider
                                                .paginatedCancelledOrdersReportList[
                                            index];
                                        final slNo = ((provider
                                                        .cancelledOrdersReportCurrentPageIndex -
                                                    1) *
                                                provider
                                                    .cancelledOrdersReportPageSize) +
                                            index +
                                            1;

                                        return Container(
                                          height: 48,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16),
                                          decoration: BoxDecoration(
                                            color: index % 2 == 0
                                                ? Colors.white
                                                : const Color(0xffF9FAFB),
                                            border: const Border(
                                              bottom: BorderSide(
                                                color: Color(0xffF1F1F1),
                                                width: 1,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              // SL.No
                                              SizedBox(
                                                width: width / 16,
                                                child: Text(
                                                  "$slNo",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black87,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 130,
                                                  ),
                                                ),
                                              ),

                                              // Cancel Date & Time
                                              SizedBox(
                                                width: width / 7,
                                                child: Text(
                                                  "${item.formattedDate} ${item.formattedTime}",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black87,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 130,
                                                  ),
                                                ),
                                              ),

                                              // Cancel Reason
                                              SizedBox(
                                                width: width / 4.5,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 8.0),
                                                  child: Text(
                                                    item.cancelReason.isNotEmpty
                                                        ? item.cancelReason
                                                        : "-",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black87,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 130,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              // Cancelled By
                                              SizedBox(
                                                width: width / 5.5,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 8.0),
                                                  child: Text(
                                                    item.cancelledStaff
                                                            .isNotEmpty
                                                        ? item.cancelledStaff
                                                        : "-",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.black87,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: width / 130,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              // Followup Remark
                                              Expanded(
                                                child: Text(
                                                  item.followupRemark.isNotEmpty
                                                      ? item.followupRemark
                                                      : "-",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black87,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: width / 130,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                        ),

                        // Bottom Pagination Controls
                        if (provider.totalCancelledOrdersReportPages > 1)
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: const BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: Color(0xffEEEEEE),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: provider
                                              .cancelledOrdersReportCurrentPageIndex >
                                          1
                                      ? () => provider
                                          .fetchPreviousCancelledOrdersPage(
                                              widget.customerId)
                                      : null,
                                  icon: const Icon(Icons.arrow_back_ios, size: 16),
                                ),
                                Row(
                                  children: List.generate(
                                    provider.totalCancelledOrdersReportPages,
                                    (index) {
                                      final pageNumber = index + 1;
                                      final bool isCurrent = provider
                                              .cancelledOrdersReportCurrentPageIndex ==
                                          pageNumber;

                                      return GestureDetector(
                                        onTap: () {
                                          provider.goToCancelledOrdersPage(
                                              pageNumber, widget.customerId);
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 4.0),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            color: isCurrent
                                                ? blue3F9D
                                                : Colors.grey[200],
                                          ),
                                          child: Text(
                                            "$pageNumber",
                                            style: TextStyle(
                                              color: isCurrent
                                                  ? Colors.white
                                                  : Colors.black87,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                IconButton(
                                  onPressed: provider
                                              .cancelledOrdersReportCurrentPageIndex <
                                          provider
                                              .totalCancelledOrdersReportPages
                                      ? () => provider
                                          .fetchNextCancelledOrdersPage(
                                              widget.customerId)
                                      : null,
                                  icon: const Icon(Icons.arrow_forward_ios,
                                      size: 16),
                                ),
                              ],
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
