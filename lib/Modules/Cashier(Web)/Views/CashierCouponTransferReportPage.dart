import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:universal_html/js.dart' as js;
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/casher_controller.dart';

class CashierCouponTransferReportPage extends StatefulWidget {
  final String cashierId;
  final String regionId;

  const CashierCouponTransferReportPage({
    super.key,
    required this.cashierId,
    required this.regionId,
  });

  @override
  State<CashierCouponTransferReportPage> createState() =>
      _CashierCouponTransferReportPageState();
}

class _CashierCouponTransferReportPageState
    extends State<CashierCouponTransferReportPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text('Coupon Transfer Report',style: GoogleFonts.poppins(),),
        backgroundColor: whiteFFFF,
        elevation: 0,
      ),
      body: Consumer<CashierProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              // Main Content
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(flex: 4,
                            child:       _buildTabSelection(provider)),
                        SizedBox(width: 10),
                        Expanded(flex: 1,child: _buildDatePicker(provider)),
                        SizedBox(width: 10),
                        if (provider.selectedReportTab != 'All' &&
                            provider.selectedReportTab != 'Warehouse')
                          Expanded(flex: 1,child: _buildStaffDropdown(provider)),
                        if (provider.selectedReportTab != 'All' &&
                            provider.selectedReportTab != 'Warehouse')
                          SizedBox(width: 10),
                        Expanded(flex: 1,child: _buildCouponDropdown(provider)),
                        SizedBox(width: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () async {
                                final String dateRangeStr = "${DateFormat("dd-MM-yyyy").format(provider.startCashierTransferDate!)} to ${DateFormat("dd-MM-yyyy").format(provider.endCashierTransferDate!)}";
                                await provider.generateCouponDistributionPDF(widget.regionId, dateRangeStr);
                              },
                              child:Container(
                                margin: EdgeInsets.only(bottom: 4),
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Center(
                                    child: Image.asset(
                                      "assets/images/vscode-icons_file-type-pdf2.png",
                                      scale: 4,
                                    )),
                              ),
                            ),
                           const SizedBox(width: 15),
                          InkWell(
                              onTap: () async {
                                final String dateRangeStr = "${DateFormat("dd-MM-yyyy").format(provider.startCashierTransferDate!)} to ${DateFormat("dd-MM-yyyy").format(provider.endCashierTransferDate!)}";
                                await provider.generateCouponDistributionExcel(widget.regionId, dateRangeStr);
                              },
                              child:Container(
                                margin: EdgeInsets.only(bottom: 4),
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Center(
                                    child: Image.asset(
                                      "assets/images/vscode-icons_file-type-excel.png",
                                      scale: 4,
                                    )
                            ))),
                                const SizedBox(width: 15),
                          InkWell(
                              onTap: () {
                                try {
                                  if (provider.filteredReportData.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('No report data available to copy.'),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                    return;
                                  }
                                 _copyReportTableToClipboard(provider);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Table copied successfully'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to copy table: $e'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 4),
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      offset: const Offset(0, 4),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.copy,
                                    color: Colors.green,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                        SizedBox(width: 16),

                        // Clear Button
                        IconButton(
                          onPressed: (){
                            provider.clearCouponReportFilter();
                            // Fetch all data without any filters
                            provider.fetchCouponTransferReport(
                              widget.cashierId,
                              widget.regionId,
                            );
                          },
                          icon: Icon(Icons.replay, color: Color(0xFF3F9DBF)),
                          tooltip: 'Clear Filters',
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    if (provider.filteredReportData.isNotEmpty) ...[
                      _buildReportResults(provider),
                    ] else if (!provider.isLoadingReport) ...[
                      Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: Text(
                            'No data available',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (provider.isLoadingReport)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: Center(
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              color: blue3F9D,
                              strokeWidth: 3,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Loading Report...',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: black1111,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDatePicker(CashierProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Date Range',
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),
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
                      title: const Text("Select Date Range"),
                      content: SizedBox(
                        width: 300,
                        height: 350,
                        child: SfDateRangePicker(
                          selectionMode: DateRangePickerSelectionMode.range,
                          initialSelectedRange: provider.startCashierTransferDate != null && provider.endCashierTransferDate != null
                              ? PickerDateRange(provider.startCashierTransferDate!, provider.endCashierTransferDate!)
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
                          child: const Text("Cancel"),
                        ),
                        ElevatedButton(
                          onPressed: (pickedRange != null && pickedRange!.startDate != null)
                              ? () {
                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd = pickedRange!.endDate ?? selectedStart;

                            Navigator.pop(dialogContext);

                            provider.startCashierTransferDate = selectedStart;
                            provider.endCashierTransferDate = selectedEnd;
                             provider.fetchCouponTransferReport(
                                  widget.cashierId,
                                  widget.regionId,
                                );
                          }
                              : null,
                          child: const Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyEBEB, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text( "${DateFormat('dd MMM yyyy')
                        .format(provider.startCashierTransferDate!)}\n-${provider.endCashierTransferDate==null?"End Date":DateFormat('dd MMM yyyy')
                        .format(provider.endCashierTransferDate!)}",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: black1111

                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  color: blue3F9D,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Tab Selection Widget - All, Warehouse, Driver, Salesman, Sales Executive
  Widget _buildTabSelection(CashierProvider provider) {
    List<String> tabs = ['All', 'Warehouse', 'Driver', 'Salesman', 'Sales Executive'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Filter by Type',
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: tabs.map((tab) {
            bool isSelected = provider.selectedReportTab == tab;
            return GestureDetector(
              onTap: () {
                provider.selectReportTab(tab);
                provider.filterReportData();
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Color(0xFF008ED0) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? Color(0xFF008ED0) : greyEBEB,
                    width: 1,
                  ),
                ),
                child: Text(
                  tab,
                  style:GoogleFonts.poppins(
                    color: isSelected ? Colors.white : black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Staff Dropdown - For Driver/Salesman/Sales Executive tabs
  Widget _buildStaffDropdown(CashierProvider provider) {
    // Get appropriate staff list based on selected tab
    List<StaffModel> staffList = [];
    String tabType = provider.selectedReportTab;

    if (tabType == 'Driver') {
      staffList = provider.driverList;
    } else if (tabType == 'Salesman') {
      staffList = provider.salesManList;
    } else if (tabType == 'Sales Executive') {
      staffList = provider.salesExecutiveList;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select $tabType',
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),

        // If a specific staff is selected (not 'All')
        provider.selectedReportStaff != 'All' && provider.selectedReportStaff != null
            ? Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      staffList.firstWhere(
                            (s) => s.staffId == provider.selectedReportStaff,
                        orElse: () => StaffModel(
                          staffId: '',
                          staffName: 'Unknown',
                          staffJobRole: '',
                          staffJobRoleId: '',
                          staffPhoneNumber: '',
                          staffRegionId: '',
                          staffRegion: '',
                        ),
                      ).staffName,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      staffList.firstWhere(
                            (s) => s.staffId == provider.selectedReportStaff,
                        orElse: () => StaffModel(
                          staffId: '',
                          staffName: '',
                          staffJobRole: '',
                          staffJobRoleId: '',
                          staffPhoneNumber: 'N/A',
                          staffRegionId: '',
                          staffRegion: '',
                        ),
                      ).staffPhoneNumber,
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, color: Colors.red),
                onPressed: () {
                  provider.selectReportStaff('All');
                  provider.filterReportData();
                },
              ),
            ],
          ),
        )
            : Autocomplete<StaffModel>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return staffList;
            }
            return staffList.where((staff) {
              return staff.staffName
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          displayStringForOption: (StaffModel staff) => staff.staffName,
          onSelected: (StaffModel staff) {
            provider.selectReportStaff(staff.staffId);
            provider.filterReportData();
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: 'Search $tabType by name...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey,fontSize: 13),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: greyEBEB, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: greyEBEB, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: blue3F9D, width: 1.5),
                ),
                prefixIcon: Icon(Icons.search, color: grey5454),
                contentPadding:
                EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: MediaQuery.of(context).size.width - 32,
                  constraints: BoxConstraints(maxHeight: 250),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final staff = options.elementAt(index);
                      return ListTile(
                        title: Text(
                          staff.staffName,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          staff.staffPhoneNumber,
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                        onTap: () => onSelected(staff),
                        hoverColor: Colors.blue.shade50,
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Coupon Dropdown - Works with reportCouponList
  Widget _buildCouponDropdown(CashierProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Coupon',
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),

        provider.selectedReportCoupon != 'All'
            ? Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.purple.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.purple.shade200),
          ),
          child: Row(
            children: [
              // Coupon Image
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/coupen_Img.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 12),

              // Coupon Details
              Expanded(
                child: Text(
                  provider.reportCouponList.firstWhere(
                        (c) => c['couponId'] == provider.selectedReportCoupon,
                    orElse: () => {'name': 'Unknown'},
                  )['name'] ?? 'Unknown',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),

              IconButton(
                icon: Icon(Icons.close, color: Colors.red),
                onPressed: () {
                  provider.selectReportCoupon('All');
                  provider.filterReportData();
                },
              ),
            ],
          ),
        )
            : Autocomplete<Map<String, dynamic>>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return provider.reportCouponList;
            }
            return provider.reportCouponList.where((coupon) {
              return (coupon['name'] ?? '')
                  .toString()
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          displayStringForOption: (Map<String, dynamic> coupon) =>
          coupon['name'] ?? '',
          onSelected: (Map<String, dynamic> coupon) {
            provider.selectReportCoupon(coupon['couponId']);
            provider.filterReportData();
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: 'Search coupon by name...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey,fontSize: 13),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: greyEBEB, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: greyEBEB, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: blue3F9D, width: 1.5),
                ),
                prefixIcon: Icon(Icons.confirmation_number_outlined,
                    color: grey5454),
                contentPadding:
                EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: MediaQuery.of(context).size.width - 32,
                  constraints: BoxConstraints(maxHeight: 250),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final coupon = options.elementAt(index);
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              'assets/coupen_Img.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: Text(
                          coupon['name'] ?? 'Unknown',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        onTap: () => onSelected(coupon),
                        hoverColor: Colors.purple.shade50,
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Report Results Section - TABLE VIEW
  Widget _buildReportResults(CashierProvider provider) {
    // Get unique coupon names for table columns
    List<String> couponColumns = [];
    if (provider.selectedReportCoupon == 'All') {
      // Show all coupons as columns
      couponColumns = provider.reportCouponList
          .map((c) => c['name'].toString())
          .toList();
    } else {
      // Show only selected coupon
      var selectedCoupon = provider.reportCouponList.firstWhere(
            (c) => c['couponId'] == provider.selectedReportCoupon,
        orElse: () => {'name': 'Unknown'},
      );
      couponColumns = [selectedCoupon['name'].toString()];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(thickness: 1, color: greyEBEB),
        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Report Results',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: black1111,
              ),
            ),
            Row(
              children: [
                // Cashier Coupon Stock Report Export Buttons
                Text(
                  'Cashier Coupon Stock Report: ',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: grey5454,
                  ),
                ),
                const SizedBox(width: 5),
                InkWell(
                  onTap: () async {
                    await provider.downloadCashierCouponStockPDF(
                        context, widget.cashierId, widget.regionId);
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: greyEBEB),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        "assets/images/vscode-icons_file-type-pdf2.png",
                        scale: 5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () async {
                    await provider.downloadCashierCouponStockExcel(
                        context, widget.cashierId, widget.regionId);
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: greyEBEB),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        "assets/images/vscode-icons_file-type-excel.png",
                        scale: 5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 20),
                // Records Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: blue3F9D.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${provider.filteredReportData.length} Records',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: blue3F9D,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 15),

        // TABLE
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: greyEBEB),
            borderRadius: BorderRadius.circular(8),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              dataRowMinHeight: 48,
              dataRowMaxHeight: 120,
              headingRowColor: MaterialStateProperty.all(
                Color(0xFFF7F7F7),
              ),
              border: TableBorder(
                horizontalInside: BorderSide(color: greyEBEB, width: 1),
                verticalInside: BorderSide(color: greyEBEB, width: 1),
              ),
              columnSpacing: 30,
              columns: [
                DataColumn(
                  label: Text(
                    'Sl',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: black1111,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Transfer Type',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: black1111,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Staff Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: black1111,
                    ),
                  ),
                ),
                // Dynamic Coupon Columns
                ...couponColumns.map(
                      (couponName) => DataColumn(
                    label: Container(
                      constraints: BoxConstraints(maxWidth: 130),
                      child: Text(
                        couponName,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.purple,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
              rows: [
                ...provider.filteredReportData.asMap().entries.map((entry) {
                  int idx = entry.key;
                  var reportItem = entry.value;
                  return DataRow(
                    cells: [
                      // Sl Cell
                      DataCell(
                        Text(
                          "${idx + 1}",
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                      ),
                      DataCell(
                        Text(
                          reportItem['transferType'] ?? 'N/A',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      // Staff Name Cell
                      DataCell(
                        Text(
                          reportItem['particular'] ?? 'N/A',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      // Coupon Count Cells
                      ...couponColumns.map((couponName) {
                        // Check if this row has this coupon
                        String count = '0';

                        // find couponId from coupon name
                        var coupon = provider.reportCouponList.firstWhere(
                              (c) => c['name'] == couponName,
                          orElse: () => {'couponId': ''},
                        );

                        var couponId = coupon['couponId'];

                        // now read from grouped coupons map
                        if (reportItem['coupons'] != null &&
                            reportItem['coupons'][couponId] != null) {
                          count = reportItem['coupons'][couponId].toString();
                        }

                        List<String> bookRanges = [];
                        if (reportItem['bookRanges'] != null &&
                            reportItem['bookRanges'][couponId] != null) {
                          bookRanges = List<String>.from(reportItem['bookRanges'][couponId]);
                        }

                        return DataCell(
                          Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: count != '0'
                                    ? Colors.purple.shade50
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
                                  if (bookRanges.isNotEmpty && count != '0') ...[
                                    const SizedBox(height: 3),
                                    ...bookRanges.map((range) => Padding(
                                      padding: const EdgeInsets.only(top: 1),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.purple.shade100.withOpacity(0.6),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          range,
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.purple.shade900,
                                          ),
                                        ),
                                      ),
                                    )),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  );
                }).toList(),

                // Bottom Total Row
                DataRow(
                  cells: [
                    // Empty cell for Sl
                    DataCell(const SizedBox.shrink()),
                    DataCell(const SizedBox.shrink()),
                    // Staff Name Column says TOTAL
                    DataCell(
                      Text(
                        'TOTAL',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: black1111,
                        ),
                      ),
                    ),
                    // Dynamic coupon totals
                    ...couponColumns.map((couponName) {
                      var coupon = provider.reportCouponList.firstWhere(
                            (c) => c['name'] == couponName,
                        orElse: () => {'couponId': ''},
                      );
                      var couponId = coupon['couponId'];

                      int colTotal = 0;
                      for (var reportItem in provider.filteredReportData) {
                        if (reportItem['coupons'] != null &&
                            reportItem['coupons'][couponId] != null) {
                          colTotal += int.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
                        }
                      }

                      return DataCell(
                        Center(
                          child: Text(
                            "$colTotal",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple.shade700,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),]
    );
  }

  void _copyReportTableToClipboard(CashierProvider provider) {
    // Get unique coupon names for table columns
    List<String> couponColumns = [];
    if (provider.selectedReportCoupon == 'All') {
      couponColumns = provider.reportCouponList
          .map((c) => c['name'].toString())
          .toList();
    } else {
      var selectedCoupon = provider.reportCouponList.firstWhere(
            (c) => c['couponId'] == provider.selectedReportCoupon,
        orElse: () => {'name': 'Unknown'},
      );
      couponColumns = [selectedCoupon['name'].toString()];
    }
    couponColumns.sort();

    final isAllTab = true;

    // 1. Generate HTML representation with styling (light blue header, borders, fonts)
    final sb = StringBuffer();
    sb.write('''
<table style="border-collapse: collapse; border: 1px solid #e0e0e0; font-family: sans-serif; font-size: 13px; color: #333333; width: 100%;">
  <thead>
    <tr style="background-color: #bbdefb; color: #1e3a8a; border-bottom: 2px solid #90caf9;">
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">Sl</th>
''');
    if (isAllTab) {
      sb.write('      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">Transfer Type</th>\n');
    }
    sb.write('      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">Staff Name</th>\n');
    for (var col in couponColumns) {
      sb.write('      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: center; font-weight: bold; color: purple;">$col</th>\n');
    }
    sb.write('''
    </tr>
  </thead>
  <tbody>
''');

    for (int i = 0; i < provider.filteredReportData.length; i++) {
      final reportItem = provider.filteredReportData[i];
      final bg = (i % 2 == 1) ? 'background-color: #f9fafb;' : 'background-color: #ffffff;';

      sb.write('    <tr style="$bg border-bottom: 1px solid #e0e0e0;">\n');
      sb.write('      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left;">${i + 1}</td>\n');
      if (isAllTab) {
        sb.write('      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left;">${reportItem['transferType'] ?? 'N/A'}</td>\n');
      }
      sb.write('      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: 500;">${reportItem['particular'] ?? 'N/A'}</td>\n');

      for (var col in couponColumns) {
        var coupon = provider.reportCouponList.firstWhere(
              (c) => c['name'] == col,
          orElse: () => {'couponId': ''},
        );
        var couponId = coupon['couponId'];
        String count = '0';
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          count = reportItem['coupons'][couponId].toString();
        }
        List<String> bookRanges = [];
        if (reportItem['bookRanges'] != null &&
            reportItem['bookRanges'][couponId] != null) {
          bookRanges = List<String>.from(reportItem['bookRanges'][couponId]);
        }
        String rangeHtml = (bookRanges.isNotEmpty && count != '0')
            ? '<br><span style="font-size: 11px; color: #4a148c; font-weight: normal;">${bookRanges.join("<br>")}</span>'
            : '';
        final countBg = count != '0' ? 'background-color: #f3e5f5; font-weight: bold; color: #7b1fa2;' : 'color: #9e9e9e;';
        sb.write('      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: center; $countBg">$count$rangeHtml</td>\n');
      }
      sb.write('    </tr>\n');
    }

    // Totals row in HTML
    sb.write('    <tr style="background-color: #ffffff; font-weight: bold; border-top: 2px solid #90caf9;">\n');
    sb.write('      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left;"></td>\n');
    if (isAllTab) {
      sb.write('      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left;"></td>\n');
    }
    sb.write('      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left; color: #1e3a8a;">TOTAL</td>\n');

    for (var col in couponColumns) {
      var coupon = provider.reportCouponList.firstWhere(
            (c) => c['name'] == col,
        orElse: () => {'couponId': ''},
      );
      var couponId = coupon['couponId'];
      int colTotal = 0;
      for (var reportItem in provider.filteredReportData) {
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          colTotal += int.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
        }
      }
      sb.write('      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: center; color: #7b1fa2;">$colTotal</td>\n');
    }
    sb.write('''
    </tr>
  </tbody>
</table>
''');

    final String htmlText = sb.toString();

    // 2. Generate TSV representation (plain text)
    final tsvSb = StringBuffer();
    // Headers
    tsvSb.write('Sl');
    if (isAllTab) {
      tsvSb.write('\tTransfer Type');
    }
    tsvSb.write('\tStaff Name');
    for (var col in couponColumns) {
      tsvSb.write('\t$col');
    }
    tsvSb.writeln();

    // Data rows
    for (int i = 0; i < provider.filteredReportData.length; i++) {
      final reportItem = provider.filteredReportData[i];
      tsvSb.write('${i + 1}');
      if (isAllTab) {
        tsvSb.write('\t${reportItem['transferType'] ?? 'N/A'}');
      }
      tsvSb.write('\t${reportItem['particular'] ?? 'N/A'}');

      for (var col in couponColumns) {
        var coupon = provider.reportCouponList.firstWhere(
              (c) => c['name'] == col,
          orElse: () => {'couponId': ''},
        );
        var couponId = coupon['couponId'];
        String count = '0';
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          count = reportItem['coupons'][couponId].toString();
        }
        List<String> bookRanges = [];
        if (reportItem['bookRanges'] != null &&
            reportItem['bookRanges'][couponId] != null) {
          bookRanges = List<String>.from(reportItem['bookRanges'][couponId]);
        }
        String cellTsv = (bookRanges.isNotEmpty && count != '0')
            ? '$count (${bookRanges.join(", ")})'
            : count;
        tsvSb.write('\t$cellTsv');
      }
      tsvSb.writeln();
    }

    // Totals row in TSV
    tsvSb.write('');
    if (isAllTab) {
      tsvSb.write('\t');
    }
    tsvSb.write('\tTOTAL');
    for (var col in couponColumns) {
      var coupon = provider.reportCouponList.firstWhere(
            (c) => c['name'] == col,
        orElse: () => {'couponId': ''},
      );
      var couponId = coupon['couponId'];
      int colTotal = 0;
      for (var reportItem in provider.filteredReportData) {
        if (reportItem['coupons'] != null &&
            reportItem['coupons'][couponId] != null) {
          colTotal += int.tryParse(reportItem['coupons'][couponId].toString()) ?? 0;
        }
      }
      tsvSb.write('\t$colTotal');
    }
    tsvSb.writeln();

    final String plainText = tsvSb.toString();

    const jsCode = r'''
      window.copyHtmlToClipboard = function(htmlText, plainText) {
        if (navigator.clipboard && window.ClipboardItem) {
          const htmlBlob = new Blob([htmlText], { type: 'text/html' });
          const textBlob = new Blob([plainText], { type: 'text/plain' });
          const item = new ClipboardItem({
            'text/html': htmlBlob,
            'text/plain': textBlob
          });
          navigator.clipboard.write([item]).then(function() {
            console.log('HTML copy successful');
          }).catch(function(err) {
            console.error('navigator.clipboard failed', err);
            fallback(htmlText);
          });
        } else {
          fallback(htmlText);
        }

        function fallback(html) {
          const container = document.createElement('div');
          container.innerHTML = html;
          container.style.position = 'fixed';
          container.style.pointerEvents = 'none';
          container.style.opacity = '0';
          document.body.appendChild(container);

          const range = document.createRange();
          range.selectNode(container);
          const selection = window.getSelection();
          selection.removeAllRanges();
          selection.addRange(range);

          try {
            document.execCommand('copy');
            console.log('Fallback copy successful');
          } catch (e) {
            console.error('Fallback copy failed', e);
          }
          selection.removeAllRanges();
          document.body.removeChild(container);
        }
      };
    ''';

    try {
      js.context.callMethod('eval', [jsCode]);
      js.context.callMethod('copyHtmlToClipboard', [htmlText, plainText]);
    } catch (e) {
      Clipboard.setData(ClipboardData(text: plainText));
    }
  }
}
