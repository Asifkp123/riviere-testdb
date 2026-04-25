import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../controller/salesExecutiveProvider.dart';

class ExecutiveCouponReportPage extends StatefulWidget {
  final String executiveId;

  const ExecutiveCouponReportPage({
    super.key,
    required this.executiveId,
  });

  @override
  State<ExecutiveCouponReportPage> createState() =>
      _ExecutiveCouponReportPageState();
}

class _ExecutiveCouponReportPageState extends State<ExecutiveCouponReportPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
      provider.fetchExecutiveCouponReport(widget.executiveId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Coupon Report",
        height: 66,
      ),
      body: Consumer<SalesExecutiveProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              // Main Content
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDatePicker(provider),

                    SizedBox(height: 20),

                    _buildCouponDropdown(provider),
                    if (provider.executiveFilteredReportData.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: SizedBox(
                          height: 38,
                          child: TextButton.icon(
                            onPressed: () => _showFullReport(context, provider),
                            icon: Icon(
                              Icons.table_chart_outlined,
                              color: blue3F9D,
                              size: 18,
                            ),
                            label: Text(
                              "View Full Table",
                              style: TextStyle(
                                color: blue3F9D,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              backgroundColor: blue3F9D.withOpacity(0.12),
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    SizedBox(height: 20),

                    if (provider.executiveFilteredReportData.isNotEmpty) ...[
                      _buildReportResults(provider),
                    ] else if (!provider.isExecutiveLoadingReport) ...[
                      Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: Text(
                            'No data available',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (provider.isExecutiveLoadingReport)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/loading.gif', scale: 4.5,),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDatePicker(SalesExecutiveProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Date',
          style: TextStyle(
            fontSize: 14,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),
        InkWell(
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: provider.executiveSelectedReportDate ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: blue3F9D,
                      onPrimary: Colors.white,
                      surface: Colors.white,
                      onSurface: Colors.black,
                    ),
                  ),
                  child: child!,
                );
              },
            );

            if (pickedDate != null) {
              provider.selectExecutiveReportDate(pickedDate);
              await provider.fetchExecutiveCouponReport(widget.executiveId);
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: greyEBEB, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd MMM yyyy').format(provider.executiveSelectedReportDate ?? DateTime.now()),
                  style: TextStyle(
                    fontSize: 15,
                    color: provider.executiveSelectedReportDate != null
                        ? black1111
                        : Colors.grey,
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

  Widget _buildCouponDropdown(SalesExecutiveProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Coupon',
          style: TextStyle(
            fontSize: 14,
            color: grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),

        provider.executiveSelectedReportCoupon != 'All'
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
                  provider.executiveReportCouponList.firstWhere(
                        (c) =>
                    c['couponId'] ==
                        provider.executiveSelectedReportCoupon,
                    orElse: () => {'name': 'Unknown'},
                  )['name'] ??
                      'Unknown',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              IconButton(
                icon: Icon(Icons.close, color: Colors.red),
                onPressed: () {
                  provider.selectExecutiveReportCoupon('All');
                  provider.filterExecutiveReportData();
                },
              ),
            ],
          ),
        )
            : Autocomplete<Map<String, dynamic>>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return provider.executiveReportCouponList;
            }
            return provider.executiveReportCouponList.where((coupon) {
              return (coupon['name'] ?? '')
                  .toString()
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          displayStringForOption: (Map<String, dynamic> coupon) =>
          coupon['name'] ?? '',
          onSelected: (Map<String, dynamic> coupon) {
            provider.selectExecutiveReportCoupon(coupon['couponId']);
            provider.filterExecutiveReportData();
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: 'Search coupon by name...',
                hintStyle: TextStyle(color: Colors.grey),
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
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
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

  Widget _buildReportResults(SalesExecutiveProvider provider) {
    List<String> couponColumns = [];
    if (provider.executiveSelectedReportCoupon == 'All') {
      couponColumns = provider.executiveReportCouponList
          .map((c) => c['name'].toString())
          .toList();
    } else {
      var selectedCoupon = provider.executiveReportCouponList.firstWhere(
            (c) => c['couponId'] == provider.executiveSelectedReportCoupon,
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
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: black1111,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: blue3F9D.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${provider.executiveFilteredReportData.length} Records',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: blue3F9D,
                ),
              ),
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
                    'Date',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: black1111,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Time',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: black1111,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'From',
                    style: TextStyle(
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
                      constraints: BoxConstraints(maxWidth: 120),
                      child: Text(
                        couponName,
                        style: TextStyle(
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
              rows: provider.executiveFilteredReportData.map((reportItem) {
                return DataRow(
                  cells: [
                    // Date Cell
                    DataCell(
                      Text(
                        reportItem['date'] ?? 'N/A',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    // Time Cell
                    DataCell(
                      Text(
                        reportItem['time'] ?? 'N/A',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                    // From Cell (Cashier Name)
                    DataCell(
                      Text(
                        reportItem['from'] ?? 'N/A',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    // Coupon Count Cells
                    ...couponColumns.map((couponName) {
                      // Check if this row has this coupon
                      String count = '0';
                      if (reportItem['couponName'] == couponName) {
                        count = reportItem['count'].toString();
                      }
                      return DataCell(
                        Center(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: count != '0'
                                  ? Colors.purple.shade50
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              count,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: count != '0'
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: count != '0'
                                    ? Colors.purple.shade700
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

void _showFullReport(BuildContext context, SalesExecutiveProvider provider) {
  Navigator.of(context).push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (context) => Scaffold(
        backgroundColor: Colors.white,
        appBar: const Appbar_Widget(
          title: "Full Coupon Report",
          height: 66,
        ),
        body: OrientationBuilder(
          builder: (context, orientation) {
            final List<Map<String, dynamic>> sortedData =
            List<Map<String, dynamic>>.from(
              provider.executiveFilteredReportData,
            )..sort((a, b) {
              final couponCompare = a['couponName']
                  .toString()
                  .compareTo(b['couponName'].toString());

              if (couponCompare != 0) return couponCompare;
              final dateTimeA = "${a['date']} ${a['time']}";
              final dateTimeB = "${b['date']} ${b['time']}";

              return dateTimeA.compareTo(dateTimeB);
            });

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: DataTable(
                  columnSpacing:
                  orientation == Orientation.landscape ? 40 : 15,
                  horizontalMargin: 10,
                  headingRowColor:
                  MaterialStateProperty.all(Colors.grey.shade100),
                  border: TableBorder.all(
                    color: Colors.grey.shade300,
                    width: 0.5,
                  ),
                  columns: const [
                    DataColumn(
                        label: Text('Date & Time',
                            style: TextStyle(fontSize: 12))),
                    DataColumn(
                        label:
                        Text('From', style: TextStyle(fontSize: 12))),
                    DataColumn(
                        label:
                        Text('Coupon', style: TextStyle(fontSize: 12))),
                    DataColumn(
                        label:
                        Text('Qty', style: TextStyle(fontSize: 12))),
                  ],
                  rows: sortedData.map((item) {
                    return DataRow(
                      cells: [
                        DataCell(
                          Text(
                            "${item['date']}\n${item['time']}",
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['from'],
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        DataCell(
                          Text(
                            item['couponName'],
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        DataCell(
                          Center(
                            child: Text(
                              item['count'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
}
