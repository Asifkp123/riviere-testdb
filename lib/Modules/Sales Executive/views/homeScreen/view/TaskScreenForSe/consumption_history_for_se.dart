import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../controller/consumptionHistoryForSEProvider.dart';

class ConsumptionHistoryForSE extends StatefulWidget {
  final String customerId;
  final String customerName;

  const ConsumptionHistoryForSE({
    super.key,
    required this.customerId,
    this.customerName = '',
  });

  @override
  State<ConsumptionHistoryForSE> createState() => _ConsumptionHistoryForSEState();
}

class _ConsumptionHistoryForSEState extends State<ConsumptionHistoryForSE> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ConsumptionHistoryForSEProvider>().initData(widget.customerId);
    });
  }

  void _showDateRangePicker(BuildContext context, ConsumptionHistoryForSEProvider provider) {
    DateTime? tempFrom = provider.fromDate;
    DateTime? tempTo = provider.toDate;

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: whiteFFFF,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: const EdgeInsets.all(16),
          content: SizedBox(
            width: 320,
            height: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Select Date Range",
                      style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: black1111),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => Navigator.pop(dialogCtx),
                    )
                  ],
                ),
                const Divider(),
                Expanded(
                  child: SfDateRangePicker(
                    backgroundColor: whiteFFFF,
                    selectionMode: DateRangePickerSelectionMode.range,
                    initialSelectedRange: PickerDateRange(provider.fromDate, provider.toDate),
                    maxDate: DateTime.now(),
                    onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                      if (args.value is PickerDateRange) {
                        tempFrom = args.value.startDate;
                        tempTo = args.value.endDate ?? args.value.startDate;
                      }
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogCtx),
                      child: Text("Cancel", style: GoogleFonts.poppins(color: grey9B9B)),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      onPressed: () {
                        if (tempFrom != null) {
                          provider.setDateRange(
                            tempFrom!,
                            tempTo ?? tempFrom!,
                            widget.customerId,
                          );
                          Navigator.pop(dialogCtx);
                        }
                      },
                      child: Text("Apply", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<ConsumptionHistoryForSEProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: provider.isCancelOrderView ? 'Cancelled Orders' : 'Consumption History',
            fontSize: font16,
            fontWeight: wt600,
            onBackPressed: () {
              Navigator.pop(context);
            },
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter & Toggle Header
                  _buildFilterAndToggleHeader(context, provider, width),
                  sizedBoxHT15,

                  // Table Area
                  Expanded(
                    child: provider.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(color: blue3F9D),
                          )
                        : provider.isCancelOrderView
                            ? _buildCancelledOrdersTable(provider, width)
                            : _buildConsumptionTable(provider, width),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilterAndToggleHeader(
    BuildContext context,
    ConsumptionHistoryForSEProvider provider,
    double width,
  ) {
    String fromFormatted = DateFormat('dd/MM/yyyy').format(provider.fromDate);
    String toFormatted = DateFormat('dd/MM/yyyy').format(provider.toDate);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Customer Name (if available)
          if (widget.customerName.isNotEmpty) ...[
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16, color: blue3F9D),
                sizedBoxWT5,
                Expanded(
                  child: Text(
                    widget.customerName,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: black1111,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
          ],

          Row(
            children: [
              // Date Range Button
              Expanded(
                child: InkWell(
                  onTap: () => _showDateRangePicker(context, provider),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: greyDADA),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calendar_month, size: 16, color: blue3F9D),
                            sizedBoxWT5,
                            Text(
                              "$fromFormatted - $toFormatted",
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: black1111,
                              ),
                            ),
                          ],
                        ),
                        const Icon(Icons.arrow_drop_down, size: 18, color: grey9B9B),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT8,

              // Reset Button
              InkWell(
                onTap: () => provider.resetToDefault3Months(widget.customerId),
                child: Container(
                  height: 38,
                  width: 38,
                  decoration: const BoxDecoration(
                    color: greyF4F5,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.replay_rounded, size: 18, color: blue3F9D),
                ),
              ),
            ],
          ),
          sizedBoxHT10,

          // Toggle Button: "Cancel Order" <-> "Customer Consumption"
          InkWell(
            onTap: () => provider.toggleView(widget.customerId),
            child: Container(
              height: 38,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: provider.isCancelOrderView ? blue3F9D : const Color.fromARGB(207, 183, 26, 15),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: (provider.isCancelOrderView ? blue3F9D : redF0303).withOpacity(0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    provider.isCancelOrderView ? Icons.history : Icons.cancel_outlined,
                    color: Colors.white,
                    size: 16,
                  ),
                  sizedBoxWT8,
                  Text(
                    provider.isCancelOrderView ? "Customer Consumption" : "Cancel Order",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 1. Customer Consumption Table ---
  // Columns: slno. | product | quantity | total amount
  Widget _buildConsumptionTable(ConsumptionHistoryForSEProvider provider, double width) {
    if (provider.consumptionList.isEmpty) {
      return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 48, color: grey9B9B.withOpacity(0.5)),
            sizedBoxHT10,
            Text(
              "No consumption records found",
              style: GoogleFonts.poppins(
                color: grey9B9B,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: width - 28),
              child: DataTable(
                headingRowHeight: 44,
                dataRowMinHeight: 48,
                dataRowMaxHeight: double.infinity,
                horizontalMargin: 12,
                columnSpacing: 18,
                headingRowColor: MaterialStateProperty.all(tableblue),
                columns: [
                  DataColumn(
                    label: Text(
                      'SL.No',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Date',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Product',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Quantity',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Total Amount',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                ],
                rows: List.generate(provider.consumptionList.length, (index) {
                  final item = provider.consumptionList[index];
                  final isEven = index % 2 == 0;

                  return DataRow(
                    color: MaterialStateProperty.all(isEven ? whiteFFFF : whiteF7F7),
                    cells: [
                      // 1. SL.No
                      DataCell(
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "${index + 1}",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),

                      // 2. Date
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            item.formattedDate,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),

                      // 3. Product
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: item.products.map((p) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                child: Text(
                                  p['name'].toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                      // 4. Quantity
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: item.products.map((p) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                child: Text(
                                  p['quantity'].toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                      // 5. Total Amount
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: item.products.map((p) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                child: Text(
                                  "${p['price']} AED",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: blue3F9D,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- 2. Cancel Order Table ---
  // Columns: slno. | cancel date | cancel reason | executive response
  Widget _buildCancelledOrdersTable(ConsumptionHistoryForSEProvider provider, double width) {
    if (provider.cancelledOrdersList.isEmpty) {
      return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cancel_presentation_outlined, size: 48, color: grey9B9B.withOpacity(0.5)),
            sizedBoxHT10,
            Text(
              "No cancelled orders found",
              style: GoogleFonts.poppins(
                color: grey9B9B,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: width - 28),
              child: DataTable(
                headingRowHeight: 44,
                dataRowMinHeight: 48,
                dataRowMaxHeight: double.infinity,
                horizontalMargin: 12,
                columnSpacing: 18,
                headingRowColor: MaterialStateProperty.all(tableblue),
                columns: [
                  DataColumn(
                    label: Text(
                      'SL.No',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Cancel Date',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Cancel Reason',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Executive Response',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: black1111,
                      ),
                    ),
                  ),
                ],
                rows: List.generate(provider.cancelledOrdersList.length, (index) {
                  final item = provider.cancelledOrdersList[index];
                  final isEven = index % 2 == 0;

                  return DataRow(
                    color: MaterialStateProperty.all(isEven ? whiteFFFF : whiteF7F7),
                    cells: [
                      // 1. SL.No
                      DataCell(
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "${index + 1}",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),

                      // 2. Cancel Date
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            item.formattedDate,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),

                      // 3. Cancel Reason
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 160),
                            child: Text(
                              item.cancelReason,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: redF0303,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 4. Executive Response
                      DataCell(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 180),
                            child: Text(
                              item.executiveResponse,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: black1111,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
