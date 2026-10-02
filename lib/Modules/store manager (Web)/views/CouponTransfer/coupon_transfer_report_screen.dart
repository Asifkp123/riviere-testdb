import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../Controllers/store_manager_web_controller.dart';
import '../../modal/couponModel.dart';

class CouponTransferReportScreen extends StatelessWidget {
  final String regionId;

  const CouponTransferReportScreen({
    super.key,
    required this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text('Coupon Transfer Report', style: GoogleFonts.poppins()),
        backgroundColor: whiteFFFF,
        elevation: 0,
        centerTitle: false,
      ),
      body: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              _buildMainContent(context, provider),
              if (provider.isLoadingReport) _buildLoadingOverlay(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMainContent(
      BuildContext context, StoreManagerWebProvider provider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFilterHeader(context, provider),
          const SizedBox(height: 20),
          _buildContentBody(provider),
        ],
      ),
    );
  }

  Widget _buildFilterHeader(
      BuildContext context, StoreManagerWebProvider provider) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Date Picker
        Expanded(flex: 1, child: _buildDatePicker(context, provider)),
        const SizedBox(width: 10),

        Expanded(flex: 1, child: _buildStaffDropdown(context, provider)),
        const SizedBox(width: 10),

        // Coupon Dropdown
        Expanded(flex: 1, child: _buildCouponDropdown(context, provider)),
        const SizedBox(width: 10),

        // Export Buttons
        _buildExportActions(provider,context),
      ],
    );
  }

  Widget _buildExportActions(StoreManagerWebProvider provider,      BuildContext context
      ) {
    print("clicking here");
    final String formattedDate;
    if (provider.reportStartDate != null && provider.reportEndDate != null) {
      formattedDate = "${DateFormat("dd-MM-yyyy").format(provider.reportStartDate!)} to ${DateFormat("dd-MM-yyyy").format(provider.reportEndDate!)}";
    } else {
      formattedDate = DateFormat("dd-MM-yyyy").format(DateTime.now());
    }
    final bool isGeneratingExport = provider.isGeneratingExport;
    return Row(
      children: [
        _ActionButton(
          iconPath: "assets/images/vscode-icons_file-type-pdf2.png",
          isLoading: provider.isGeneratingPdf,
          onTap: isGeneratingExport ? () {} : () => provider.generateCouponDistributionPDF(regionId, formattedDate,),
        ),
        const SizedBox(width: 15),
        _ActionButton(
          iconPath: "assets/images/vscode-icons_file-type-excel.png",
          isLoading: provider.isGeneratingExcel,
          onTap: isGeneratingExport ? () {} : () => provider.generateCouponDistributionExcel(regionId, formattedDate),
        ),
      ],
    );
  }

  Widget _buildContentBody(StoreManagerWebProvider provider) {
    if (provider.filteredReportData.isNotEmpty) {
      return _buildReportResults(provider);
    }

    if (!provider.isLoadingReport) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(60),
          child:
              Text('No data available', style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  // --- UI Components Moved to Methods ---

  Widget _buildDatePicker(
      BuildContext context, StoreManagerWebProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _LabelText('Date Range'),
        const SizedBox(height: 10),
        InkWell(
          onTap: () async {
            PickerDateRange? pickedRange;

            await showDialog(
              barrierDismissible: false,
              context: context,
              builder: (dialogContext) {
                return StatefulBuilder(
                  builder: (context, setDialogState) {
                    return AlertDialog(
                      title: Text("Select Date Range", style: GoogleFonts.poppins()),
                      content: SizedBox(
                        width: 300,
                        height: 350,
                        child: SfDateRangePicker(
                          selectionMode: DateRangePickerSelectionMode.range,
                          initialSelectedRange: provider.reportStartDate != null && provider.reportEndDate != null
                              ? PickerDateRange(provider.reportStartDate!, provider.reportEndDate!)
                              : null,
                          minDate: DateTime(2020),
                          maxDate: DateTime.now(),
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
                          child: Text("Cancel", style: GoogleFonts.poppins()),
                        ),
                        ElevatedButton(
                          onPressed: (pickedRange != null && pickedRange!.startDate != null)
                              ? () async {
                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd = pickedRange!.endDate ?? selectedStart;

                            Navigator.pop(dialogContext);

                            provider.selectReportDateRange(selectedStart, selectedEnd);
                            await provider.fetchCouponTransferReport(regionId);
                          }
                              : null,
                          child: Text("OK", style: GoogleFonts.poppins()),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: _boxDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  provider.reportStartDate != null
                      ? "${DateFormat('dd/MM/yyyy').format(provider.reportStartDate!)}-${provider.reportEndDate == null ? "End date" : DateFormat('dd/MM/yyyy').format(provider.reportEndDate!)}"
                      : 'Select Date Range',
                  style: GoogleFonts.poppins(fontSize: 13),
                ),
                const Icon(Icons.calendar_today, color: blue3F9D, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStaffDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
    // Use a temporary controller or handle it via a persistent one in the provider
    // to ensure the text clears when provider.selectedCashier is null.
    final TextEditingController controller = TextEditingController(
      text: provider.selectedCashier?.staffName ?? "",
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _LabelText('Select Cashier'),
        const SizedBox(height: 10),
        Autocomplete<CashierModel>(

          optionsBuilder: (TextEditingValue textEditingValue) {
            if (provider.cashierList.isEmpty)
              return const Iterable<CashierModel>.empty();
            return provider.cashierList.where((cashier) => ((cashier as CashierModel?)?.staffName ?? "")
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase()));
          },
          displayStringForOption: (option) => option.staffName,

          // Custom Field (Search Box)
          fieldViewBuilder:
              (context, fieldController, focusNode, onFieldSubmitted) {
            // Sync internal Autocomplete controller with Provider state for clearing
            if (provider.selectedCashier == null &&
                fieldController.text.isNotEmpty) {
              WidgetsBinding.instance
                  .addPostFrameCallback((_) => fieldController.clear());
            }

            return TextField(
              controller: fieldController,
              focusNode: focusNode,
              style: GoogleFonts.poppins(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: greyEBEB)),  focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: greyEBEB)),  enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: greyEBEB)),  errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: greyEBEB)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                hintText: "Search Cashier...",
                hintStyle:
                    GoogleFonts.poppins(color: Colors.grey, fontSize: 13,height: 1),
                prefixIcon:
                    const Icon(Icons.search, size: 20, color: grey5454),
                suffixIcon: InkWell(
                  onTap: () {
                    if (provider.selectedCashier != null) {
                      fieldController.clear();
                      provider
                          .clearCashierSelection();
                      provider.filterReportData(); // Ensure this method exists in your provider
                      FocusScope.of(context).unfocus();
                    }
                  },
                  child: Icon(
                    provider.selectedCashier == null
                        ? Icons.keyboard_arrow_down
                        : Icons.close,
                    color: grey5454,
                    size: 20,
                  ),
                ),
              ),
            );
          },

          // Custom Results List (Dropdown Menu)
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4.0,
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                child: Container(
                  width: 300, // Fixed width for web/desktop standard
                  constraints: const BoxConstraints(maxHeight: 250),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final option = options.elementAt(index);
                      return ListTile(
                        title: Text(option.staffName,
                            style: GoogleFonts.poppins(fontSize: 14)),
                        onTap: () => onSelected(option),
                        hoverColor: Colors.blue.shade50,
                        shape: Border(
                            bottom: BorderSide(color: Colors.grey.shade100)),
                      );
                    },
                  ),
                ),
              ),
            );
          },

          onSelected: (selection) {
            provider.selectedCashier = selection;
            provider.filterReportData();
            // Logic from your snippet:
            provider.fetchSelectedStaffCoupons(selection.staffId);
            FocusScope.of(context).unfocus();
          },
        ),
      ],
    );
  }

  Widget _buildCouponDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _LabelText('Select Coupon'),
        const SizedBox(height: 10),
        Autocomplete<Map<String, dynamic>>(
          optionsBuilder: (value) => value.text.isEmpty
              ? provider.reportCouponList
              : provider.reportCouponList.where((c) => c['name']
                  .toString()
                  .toLowerCase()
                  .contains(value.text.toLowerCase())),
          displayStringForOption: (c) => c['name'] ?? '',
          onSelected: (c) {
            provider.selectReportCoupon(c['couponId']);
            provider.filterReportData();
          },
          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: _inputDecoration('Search coupon...',
                  Icons.confirmation_number_outlined, provider,controller),
            );
          },
        ),
      ],
    );
  }

  Widget _buildReportResults(StoreManagerWebProvider provider) {
    List<Map<String, dynamic>> couponColumns = provider.selectedReportCoupon == 'All'
        ? provider.reportCouponList
        : [
            provider.reportCouponList
                .firstWhere((c) =>
                    c['couponId'] == provider.selectedReportCoupon)
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: 15),
        _buildTableHeader(provider.filteredReportData.length),
        const SizedBox(height: 15),
        _buildDataTable(provider, couponColumns),
      ],
    );
  }

  Widget _buildTableHeader(int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Report Results',
            style:
                GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
              color: blue3F9D.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6)),
          child: Text('$count Records',
              style:  GoogleFonts.poppins(
                  color: blue3F9D, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildDataTable(
      StoreManagerWebProvider provider, List<Map<String, dynamic>> couponColumns) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: greyEBEB),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 48,
          dataRowMaxHeight: 75,
          headingRowColor: MaterialStateProperty.all(
            const Color(0xFFF7F7F7),
          ),
          border: const TableBorder(
            horizontalInside: BorderSide(color: greyEBEB, width: 1),
            verticalInside: BorderSide(color: greyEBEB, width: 1),
          ),
          columnSpacing: 30,
          columns: [
            DataColumn(
                label: Text(
              'Date',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: black1111,
              ),
            )),
            DataColumn(
                label: Text(
              'Time',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: black1111,
              ),
            )),
            DataColumn(
                label: Text(
              'Cashier',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: black1111,
              ),
            )),
            ...couponColumns.map((coupon) {
              String name = coupon['name']?.toString() ?? '';
              String itemCode = coupon['itemCode']?.toString() ?? '';
              String displayText = itemCode.isNotEmpty ? "$itemCode - $name" : name;
              return DataColumn(
                    label: Text(
                  displayText,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.purple,
                  ),
                  overflow: TextOverflow.ellipsis,
                ));
            }),
          ],
          rows: provider.filteredReportData.map((item) {
            return DataRow(cells: [
              DataCell(Text(
                provider.formatDateStr(item['date'] ?? ''),
                style: GoogleFonts.poppins(fontSize: 13),
              )),
              DataCell(Text(
                provider.formatTimeStr(item['time'] ?? ''),
                style: GoogleFonts.poppins(fontSize: 13),
              )),
              DataCell(Text(
                item['particular'] ?? '',
                style: GoogleFonts.poppins(fontSize: 13),
              )),
              ...couponColumns.map((coupon) {
                final couponId = (coupon['couponId'] ?? '').toString();
                String count = (item['coupons'] != null &&
                        item['coupons'][couponId] != null)
                    ? item['coupons'][couponId].toString()
                    : '0';

                List<String> bookRanges = [];
                if (item['bookRanges'] != null &&
                    item['bookRanges'][couponId] != null) {
                  bookRanges = List<String>.from(item['bookRanges'][couponId]);
                }

                return DataCell(
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: count != '0'
                            ? Colors.purple.shade50.withOpacity(0.4)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            count,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: count != '0'
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              color: count != '0'
                                  ? Colors.purple.shade700
                                  : Colors.grey,
                            ),
                          ),
                          if (count != '0' && bookRanges.isNotEmpty)
                            ...bookRanges.map((range) => Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.purple.shade100.withOpacity(0.7),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      range,
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.purple.shade900,
                                      ),
                                    ),
                                  ),
                                )),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ]);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.3),
      child: Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(color: blue3F9D),
                const SizedBox(height: 16),
                Text('Loading Report...',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets & Styles ---

  InputDecoration _inputDecoration(
      String hint,
      IconData icon,
      StoreManagerWebProvider provider,
      TextEditingController controller, // <-- Add this parameter
      ) {
    return InputDecoration(
      hintText: hint,
     hintStyle:  GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
      prefixIcon: Icon(icon, color: grey5454),
      filled: true,
      fillColor: Colors.white,
      // Only show the clear icon if a specific coupon is selected
      suffixIcon: provider.selectedReportCoupon != 'All'
          ? IconButton(
        icon: const Icon(Icons.close, color: Colors.black, size: 20),
        onPressed: () {
          controller.clear(); // 1. Clear the actual text field UI
          provider.selectReportCoupon('All'); // 2. Update the logic
          provider.filterReportData(); // 3. Refresh the list
          FocusManager.instance.primaryFocus?.unfocus(); // 4. Optional: hide keyboard
        },
      )
          : const Icon(Icons.arrow_drop_down, color: grey5454), // Show arrow if empty
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: greyEBEB)),  focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: greyEBEB)),  enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: greyEBEB)),  errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: greyEBEB)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: greyEBEB),
    );
  }
}

class _LabelText extends StatelessWidget {
  final String text;
  const _LabelText(this.text);
  @override
  Widget build(BuildContext context) =>
      Text(text, style:  GoogleFonts.poppins(color: Colors.grey, fontSize: 13),);
}

class _ActionButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;
  final bool isLoading;
  const _ActionButton({
    required this.iconPath,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2))
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Image.asset(iconPath, scale: 4),
        ),
      ),
    );
  }
}
