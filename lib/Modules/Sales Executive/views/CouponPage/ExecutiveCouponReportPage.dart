import 'package:cloud_firestore/cloud_firestore.dart';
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
  String? _expandedReportKey;
  Map<String, dynamic>? _expandedReportItem;
  List<String> _expandedNumbers = [];
  bool _isLoadingReportNumbers = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
      provider.fetchExecutiveCouponReport(widget.executiveId);
    });
  }

  List<String> _resolveReportCouponNumbers(Map<String, dynamic> c) {
    List<String> result = [];

    var rawBookIds = c['bookIds'] ??
        c['resolvedBookIds'] ??
        c['books'] ??
        c['couponNumbers'] ??
        c['BOOK_IDS'];
    if (rawBookIds is List && rawBookIds.isNotEmpty) {
      for (var b in rawBookIds) {
        if (b != null && b.toString().trim().isNotEmpty) {
          String str = b.toString().trim();
          final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
          if (match != null) {
            result.add("${match.group(1)} ${match.group(2)}");
          } else {
            result.add(str);
          }
        }
      }
      if (result.isNotEmpty) return result;
    }

    var startVal = c['startBookNumber'] ??
        c['START_BOOK'] ??
        c['startBook'] ??
        c['START_BOOK_NUMBER'];
    var endVal = c['endBookNumber'] ??
        c['END_BOOK'] ??
        c['endBook'] ??
        c['END_BOOK_NUMBER'];
    var seriesVal = c['serialNumber'] ??
        c['SERIES_NAME'] ??
        c['seriesName'] ??
        '';
    String series = seriesVal.toString().trim();

    if (startVal != null && endVal != null) {
      int? sNum = int.tryParse(
          startVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      int? eNum = int.tryParse(
          endVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      if (sNum != null && eNum != null && eNum >= sNum && (eNum - sNum) <= 500) {
        for (int i = sNum; i <= eNum; i++) {
          result.add(series.isNotEmpty ? "$series $i" : "$i");
        }
        return result;
      }
    }

    return result;
  }

  Future<void> _openReportDetails(
      String itemKey, Map<String, dynamic> reportItem) async {
    setState(() {
      _expandedReportKey = itemKey;
      _expandedReportItem = reportItem;
      _expandedNumbers = [];
      _isLoadingReportNumbers = true;
    });

    final cData = (reportItem['couponData'] is Map)
        ? Map<String, dynamic>.from(reportItem['couponData'])
        : <String, dynamic>{};

    List<String> local = _resolveReportCouponNumbers(cData);
    if (local.isNotEmpty) {
      if (mounted && _expandedReportKey == itemKey) {
        setState(() {
          _expandedNumbers = local;
          _isLoadingReportNumbers = false;
        });
      }
      return;
    }

    final tId = (reportItem['transferId'] ?? '').toString().trim();
    if (tId.isNotEmpty) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('COUPON_BOOK_TRANSFERS')
            .doc(tId)
            .get();
        if (doc.exists && mounted && _expandedReportKey == itemKey) {
          final d = doc.data()!;
          List<String> list = [];
          var bIds = d['bookIds'];
          if (bIds is List && bIds.isNotEmpty) {
            for (var b in bIds) {
              if (b != null && b.toString().trim().isNotEmpty) {
                String str = b.toString().trim();
                final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
                if (match != null) {
                  list.add("${match.group(1)} ${match.group(2)}");
                } else {
                  list.add(str);
                }
              }
            }
          }
          if (list.isEmpty &&
              d['startBookNumber'] != null &&
              d['endBookNumber'] != null) {
            int s = (d['startBookNumber'] as num).toInt();
            int e = (d['endBookNumber'] as num).toInt();
            String ser =
                (d['seriesName'] ?? d['serialNumber'] ?? '').toString();
            for (int i = s; i <= e; i++) {
              list.add(ser.isNotEmpty ? "$ser $i" : "$i");
            }
          }
          if (list.isNotEmpty && mounted && _expandedReportKey == itemKey) {
            setState(() {
              _expandedNumbers = list;
              _isLoadingReportNumbers = false;
            });
            return;
          }
        }
      } catch (e) {
        debugPrint("Error fetching fallback numbers: $e");
      }
    }

    if (mounted && _expandedReportKey == itemKey) {
      setState(() {
        _isLoadingReportNumbers = false;
      });
    }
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
                        Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,),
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
                    // Coupon Count Cells with Expandable Arrow Down
                    ...couponColumns.map((couponName) {
                      String count = '0';
                      bool hasCoupon = reportItem['couponName'] == couponName;
                      if (hasCoupon) {
                        count = reportItem['count'].toString();
                      }

                      if (!hasCoupon || count == '0') {
                        return const DataCell(
                          Center(
                            child: Text(
                              '0',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        );
                      }

                      final String itemKey =
                          "${reportItem['transferId'] ?? ''}_${reportItem['couponId'] ?? ''}_$couponName";
                      final bool isExpanded = (_expandedReportKey == itemKey);

                      return DataCell(
                        Center(
                          child: InkWell(
                            onTap: () {
                              if (_expandedReportKey == itemKey) {
                                setState(() {
                                  _expandedReportKey = null;
                                  _expandedReportItem = null;
                                  _expandedNumbers = [];
                                });
                              } else {
                                _openReportDetails(itemKey, reportItem);
                              }
                            },
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: isExpanded
                                    ? const Color(0xFFF3E8FF)
                                    : Colors.purple.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: isExpanded
                                      ? const Color(0xFF7E22CE)
                                      : Colors.purple.shade200,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    count,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: isExpanded
                                          ? const Color(0xFF7E22CE)
                                          : Colors.purple.shade700,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up_rounded
                                        : Icons.keyboard_arrow_down_rounded,
                                    size: 16,
                                    color: isExpanded
                                        ? const Color(0xFF7E22CE)
                                        : Colors.purple.shade700,
                                  ),
                                ],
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

        // Expandable Coupon Numbers Details Section (Accordion style)
        if (_expandedReportItem != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFF7E22CE).withOpacity(0.3),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          CupertinoIcons.ticket_fill,
                          color: Color(0xFF7E22CE),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "${_expandedReportItem!['couponName']} (${_expandedReportItem!['count']} Books)",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          _expandedReportKey = null;
                          _expandedReportItem = null;
                          _expandedNumbers = [];
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(Icons.close_rounded,
                            size: 18, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "From: ${_expandedReportItem!['from']} • ${_expandedReportItem!['date']} ${_expandedReportItem!['time']}",
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF64748B)),
                ),
                const Divider(height: 16),
                if (_isLoadingReportNumbers)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF7E22CE),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Loading coupon numbers...",
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF64748B)),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_expandedNumbers.isEmpty)
                  const Text(
                    "No specific coupon serial numbers recorded.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Transferred Coupon Numbers (${_expandedNumbers.length}):",
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: _expandedNumbers.map((numStr) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(6),
                              border:
                                  Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.confirmation_number_outlined,
                                  size: 11,
                                  color: Color(0xFF7E22CE),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  numStr,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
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
                    final qtyStr = item['count'].toString();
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
                            child: InkWell(
                              onTap: () {
                                _showCouponNumbersBottomSheet(context, item);
                              },
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.purple.shade50,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: Colors.purple.shade200,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      qtyStr,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.purple.shade700,
                                      ),
                                    ),
                                    const SizedBox(width: 3),
                                    Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 14,
                                      color: Colors.purple.shade700,
                                    ),
                                  ],
                                ),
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

void _showCouponNumbersBottomSheet(
    BuildContext context, Map<String, dynamic> item) {
  List<String> resolveNumbers(Map<String, dynamic> c) {
    List<String> result = [];
    var rawBookIds = c['bookIds'] ??
        c['resolvedBookIds'] ??
        c['books'] ??
        c['couponNumbers'] ??
        c['BOOK_IDS'];
    if (rawBookIds is List && rawBookIds.isNotEmpty) {
      for (var b in rawBookIds) {
        if (b != null && b.toString().trim().isNotEmpty) {
          String str = b.toString().trim();
          final m = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
          if (m != null) {
            result.add("${m.group(1)} ${m.group(2)}");
          } else {
            result.add(str);
          }
        }
      }
      if (result.isNotEmpty) return result;
    }
    var startVal = c['startBookNumber'] ??
        c['START_BOOK'] ??
        c['startBook'] ??
        c['START_BOOK_NUMBER'];
    var endVal = c['endBookNumber'] ??
        c['END_BOOK'] ??
        c['endBook'] ??
        c['END_BOOK_NUMBER'];
    var seriesVal = c['serialNumber'] ??
        c['SERIES_NAME'] ??
        c['seriesName'] ??
        '';
    String series = seriesVal.toString().trim();
    if (startVal != null && endVal != null) {
      int? sNum = int.tryParse(
          startVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      int? eNum = int.tryParse(
          endVal.toString().replaceAll(RegExp(r'[^0-9]'), ''));
      if (sNum != null && eNum != null && eNum >= sNum && (eNum - sNum) <= 500) {
        for (int i = sNum; i <= eNum; i++) {
          result.add(series.isNotEmpty ? "$series $i" : "$i");
        }
        return result;
      }
    }
    return result;
  }

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) {
      final cData = (item['couponData'] is Map)
          ? Map<String, dynamic>.from(item['couponData'])
          : <String, dynamic>{};
      List<String> numbers = resolveNumbers(cData);

      return StatefulBuilder(
        builder: (context, setSheetState) {
          return FutureBuilder<List<String>>(
            future: numbers.isNotEmpty
                ? Future.value(numbers)
                : () async {
                    final tId = (item['transferId'] ?? '').toString().trim();
                    if (tId.isEmpty) return <String>[];
                    try {
                      final doc = await FirebaseFirestore.instance
                          .collection('COUPON_BOOK_TRANSFERS')
                          .doc(tId)
                          .get();
                      if (doc.exists) {
                        final d = doc.data()!;
                        List<String> list = [];
                        var bIds = d['bookIds'];
                        if (bIds is List) {
                          for (var b in bIds) {
                            if (b != null && b.toString().trim().isNotEmpty) {
                              String str = b.toString().trim();
                              final m =
                                  RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(str);
                              if (m != null) {
                                list.add("${m.group(1)} ${m.group(2)}");
                              } else {
                                list.add(str);
                              }
                            }
                          }
                        }
                        if (list.isEmpty &&
                            d['startBookNumber'] != null &&
                            d['endBookNumber'] != null) {
                          int s = (d['startBookNumber'] as num).toInt();
                          int e = (d['endBookNumber'] as num).toInt();
                          String ser =
                              (d['seriesName'] ?? d['serialNumber'] ?? '')
                                  .toString();
                          for (int i = s; i <= e; i++) {
                            list.add(ser.isNotEmpty ? "$ser $i" : "$i");
                          }
                        }
                        return list;
                      }
                    } catch (_) {}
                    return <String>[];
                  }(),
            builder: (context, snapshot) {
              final loadedList = snapshot.data ?? numbers;
              final isLoading =
                  snapshot.connectionState == ConnectionState.waiting &&
                      numbers.isEmpty;

              return Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(CupertinoIcons.ticket_fill,
                                color: Color(0xFF7E22CE), size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "${item['couponName']} (${item['count']} Books)",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    Text(
                      "From: ${item['from']} • ${item['date']} ${item['time']}",
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF64748B)),
                    ),
                    const Divider(height: 20),
                    if (isLoading)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFF7E22CE)),
                        ),
                      )
                    else if (loadedList.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: Text(
                            "No specific coupon serial numbers recorded",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: SingleChildScrollView(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: loadedList.map((numStr) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                      color: const Color(0xFFE2E8F0)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.confirmation_number_outlined,
                                      size: 13,
                                      color: Color(0xFF7E22CE),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      numStr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      );
    },
  );
}
