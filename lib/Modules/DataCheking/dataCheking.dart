import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

// ─── Model ────────────────────────────────────────────────────────────────────

class TransferProductRow {
  final String productName;
  final String transferTo;
  final String routeOrExecutive;
  int loadedQty;
  int unloadedQty;
  final String transferId;
  final String status;

  int get balance => loadedQty - unloadedQty;

  TransferProductRow({
    required this.productName,
    required this.transferTo,
    required this.routeOrExecutive,
    required this.loadedQty,
    required this.unloadedQty,
    required this.transferId,
    required this.status,
  });
}

// ─── Page ─────────────────────────────────────────────────────────────────────

class StockTransferReportPage extends StatefulWidget {
  const StockTransferReportPage({super.key});

  @override
  State<StockTransferReportPage> createState() =>
      _StockTransferReportPageState();
}

class _StockTransferReportPageState extends State<StockTransferReportPage> {
  // ── Filter state ──────────────────────────────────────────────────────────
  String? _selectedRegionId;
  String? _selectedRegionName;
  DateTime _selectedDate = DateTime.now();
  String _searchMode = 'route'; // 'route' or 'exec'
  final TextEditingController _searchCtrl = TextEditingController();

  // ── UI state ──────────────────────────────────────────────────────────────
  bool _isLoading = false;
  bool _hasSearched = false;
  List<TransferProductRow> _rows = [];
  List<Map<String, dynamic>> _regions = [];

  // ── Summary ───────────────────────────────────────────────────────────────
  int get _totalLoaded => _rows.fold(0, (s, r) => s + r.loadedQty);
  int get _totalUnloaded => _rows.fold(0, (s, r) => s + r.unloadedQty);
  int get _totalBalance => _totalLoaded - _totalUnloaded;

  @override
  void initState() {
    super.initState();
    _fetchRegions();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ── Fetch regions dropdown ────────────────────────────────────────────────
  Future<void> _fetchRegions() async {
    try {
      final snap =
      await FirebaseFirestore.instance.collection('REGIONS').get();
      setState(() {
        _regions = snap.docs.map((d) {
          final data = d.data();
          return {
            // REGION_ID field inside the doc (the long number string)
            'id':   (data['REGION_ID']   ?? d.id) as String,
            'name': (data['REGION_NAME'] ?? '')   as String,
          };
        }).toList();
      });
    } catch (e) {
      debugPrint('Region fetch error: $e');
    }
  }

  // ── Date picker ───────────────────────────────────────────────────────────
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // MAIN FIRESTORE FETCH
  // ─────────────────────────────────────────────────────────────────────────
  Future<void> _generate() async {
    if (_selectedRegionId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a region first')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _hasSearched = false;
      _rows = [];
    });

    try {
      // ── Build day-start and day-end timestamps ────────────────────────────
      final dayStart = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        0, 0, 0,
      );
      final dayEnd = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        23, 59, 59,
      );

      // ── Firestore query ───────────────────────────────────────────────────
      //
      //  Step 1 – always applied:
      //    .where('REGION_ID',       isEqualTo: _selectedRegionId)   ← from dropdown
      //    .where('TRANSFER_STATUS', isEqualTo: 'Approved')          ← only approved
      //    .where('ADDED_DATE',      isGreaterThanOrEqualTo: dayStart)
      //    .where('ADDED_DATE',      isLessThanOrEqualTo:    dayEnd)
      //
      //  Step 2 – optional, only when user typed something:
      //    route mode → .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: value)
      //    exec  mode → .where('SALES_EXECUTIVE_NAME',     isEqualTo: value)
      //
      //  ⚠️  Firestore composite index required:
      //       REGION_ID  +  TRANSFER_STATUS  +  ADDED_DATE  (ASC)
      //      Add it in Firebase Console → Firestore → Indexes → Composite.

      Query<Map<String, dynamic>> query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID',       isEqualTo: _selectedRegionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE',      isGreaterThanOrEqualTo: Timestamp.fromDate(dayStart))
          .where('ADDED_DATE',      isLessThanOrEqualTo:    Timestamp.fromDate(dayEnd));

      final searchVal = _searchCtrl.text.trim();

      if (searchVal.isNotEmpty) {
        if (_searchMode == 'route') {
          // filter by route number
          query = query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: searchVal);
        } else {
          // filter by executive name
          query = query.where('SALES_EXECUTIVE_NAME', isEqualTo: searchVal);
        }
      }

      final snap = await query.get();

      // ── Loop docs → accumulate products ───────────────────────────────────
      //
      //  Each document is either LOADED or UNLOADED.
      //  We group by:  productName + transferTo + routeOrExec
      //  So the same product going to the same route/exec ends up in one row,
      //  with loadedQty and unloadedQty summed separately.

      final Map<String, TransferProductRow> productMap = {};

      for (final doc in snap.docs) {
        final data = doc.data();

        final transferType = (data['TRANSFER_TYPE']   ?? '') as String; // 'LOADED' or 'UNLOADED'
        final transferTo   = (data['TRANSFER_TO']     ?? '') as String; // 'Route' or 'Sales Executive'
        final transferId   = (data['TRANSFER_ID']     ?? '') as String;
        final status       = (data['TRANSFER_STATUS'] ?? '') as String;

        // Destination label shown in the table
        final routeOrExec = transferTo == 'Route'
            ? (data['TRANSFER_TO_ROUTE_NUMBER'] ?? '') as String
            : (data['SALES_EXECUTIVE_NAME']     ?? '') as String;

        final isLoaded   = transferType == 'LOADED';
        final isUnloaded = transferType == 'UNLOADED';

        // ── 1. Filled 5-gallon bottle field ──────────────────────────────
        final filled5 = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        if (filled5 > 0) {
          _accumulate(
            map:         productMap,
            productName: 'Filled 5 gallon bottle',
            transferTo:  transferTo,
            routeOrExec: routeOrExec,
            loaded:      isLoaded   ? filled5 : 0,
            unloaded:    isUnloaded ? filled5 : 0,
            transferId:  transferId,
            status:      status,
          );
        }

        // ── 2. Empty 5-gallon bottle field ────────────────────────────────
        final empty5 = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        if (empty5 > 0) {
          _accumulate(
            map:         productMap,
            productName: 'Empty 5 gallon bottle',
            transferTo:  transferTo,
            routeOrExec: routeOrExec,
            loaded:      isLoaded   ? empty5 : 0,
            unloaded:    isUnloaded ? empty5 : 0,
            transferId:  transferId,
            status:      status,
          );
        }

        // ── 3. OTHER_PRODUCTS array ───────────────────────────────────────
        final others = (data['OTHER_PRODUCTS'] as List<dynamic>?) ?? [];
        for (final item in others) {
          final p    = item as Map<String, dynamic>;
          final qty  = (p['quantity']    ?? 0)  as int;
          final name = (p['productName'] ?? '') as String;
          if (qty > 0 && name.isNotEmpty) {
            _accumulate(
              map:         productMap,
              productName: name,
              transferTo:  transferTo,
              routeOrExec: routeOrExec,
              loaded:      isLoaded   ? qty : 0,
              unloaded:    isUnloaded ? qty : 0,
              transferId:  transferId,
              status:      status,
            );
          }
        }
      }

      setState(() {
        _rows        = productMap.values.toList();
        _isLoading   = false;
        _hasSearched = true;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Fetch error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  // ── Accumulate helper ─────────────────────────────────────────────────────
  void _accumulate({
    required Map<String, TransferProductRow> map,
    required String productName,
    required String transferTo,
    required String routeOrExec,
    required int    loaded,
    required int    unloaded,
    required String transferId,
    required String status,
  }) {
    final key = '$productName||$transferTo||$routeOrExec';
    if (map.containsKey(key)) {
      // Same product + same destination → just add quantities
      map[key]!.loadedQty   += loaded;
      map[key]!.unloadedQty += unloaded;
    } else {
      map[key] = TransferProductRow(
        productName:      productName,
        transferTo:       transferTo,
        routeOrExecutive: routeOrExec,
        loadedQty:        loaded,
        unloadedQty:      unloaded,
        transferId:       transferId,
        status:           status,
      );
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Stock Transfer Report'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          _buildFilterSection(),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : !_hasSearched
                ? _buildHint()
                : _rows.isEmpty
                ? _buildNoResults()
                : _buildResults(),
          ),
        ],
      ),
    );
  }

  // ── Filter card ───────────────────────────────────────────────────────────
  Widget _buildFilterSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: _buildRegionDropdown()),
            const SizedBox(width: 12),
            Expanded(child: _buildDatePicker()),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            _toggleBtn('Route number', 'route'),
            const SizedBox(width: 8),
            _toggleBtn('Executive name', 'exec'),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: _searchMode == 'route'
                      ? 'Route number (optional)…'
                      : 'Executive name (optional)…',
                  hintStyle: TextStyle(
                      fontSize: 13, color: Colors.grey.shade400),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300, width: 0.8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300, width: 0.8),
                  ),
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _isLoading ? null : _generate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: const Text('Generate',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14)),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildRegionDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedRegionId,
      hint: const Text('Select region',
          style: TextStyle(fontSize: 13)),
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
          BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
          BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
      ),
      items: _regions
          .map((r) => DropdownMenuItem<String>(
        value: r['id'] as String,
        child: Text(r['name'] as String,
            style: const TextStyle(fontSize: 13)),
      ))
          .toList(),
      onChanged: (v) => setState(() {
        _selectedRegionId   = v;
        _selectedRegionName =
        _regions.firstWhere((r) => r['id'] == v)['name'] as String;
      }),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          border:
          Border.all(color: Colors.grey.shade300, width: 0.8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined,
              size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text(DateFormat('dd MMM yyyy').format(_selectedDate),
              style: const TextStyle(fontSize: 13)),
        ]),
      ),
    );
  }

  Widget _toggleBtn(String label, String mode) {
    final active = _searchMode == mode;
    return GestureDetector(
      onTap: () => setState(() {
        _searchMode = mode;
        _searchCtrl.clear();
      }),
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color:
          active ? const Color(0xFF2563EB) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active
                ? const Color(0xFF2563EB)
                : Colors.grey.shade300,
            width: 0.8,
          ),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: active ? Colors.white : Colors.grey.shade700)),
      ),
    );
  }

  // ── Summary cards ─────────────────────────────────────────────────────────
  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
      child: Row(children: [
        _metricCard('Total Loaded',   _totalLoaded,
            const Color(0xFF1D4ED8), const Color(0xFFEFF6FF)),
        const SizedBox(width: 10),
        _metricCard('Total Unloaded', _totalUnloaded,
            const Color(0xFF166534), const Color(0xFFF0FDF4)),
        const SizedBox(width: 10),
        _metricCard(
          'Balance', _totalBalance,
          _totalBalance >= 0
              ? const Color(0xFF1D4ED8)
              : const Color(0xFF991B1B),
          _totalBalance >= 0
              ? const Color(0xFFEFF6FF)
              : const Color(0xFFFEF2F2),
        ),
      ]),
    );
  }

  Widget _metricCard(
      String label, int value, Color textColor, Color bgColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10)),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 11,
                      color: textColor.withOpacity(0.75),
                      fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text('$value',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: textColor)),
            ]),
      ),
    );
  }

  // ── Results ───────────────────────────────────────────────────────────────
  Widget _buildResults() {
    return Column(
      children: [
        // summary cards — fixed, not scrolling
        _buildSummaryCards(),

        // table — takes remaining space, scrolls vertically
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200, width: 0.8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                    child: Text(
                      '${_rows.length} row(s) · '
                          '${DateFormat('dd MMM yyyy').format(_selectedDate)}'
                          '${_selectedRegionName != null ? ' · $_selectedRegionName' : ''}',
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ),
                  const Divider(height: 1, thickness: 0.5),
                  // horizontal + vertical scroll for table
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowHeight: 38,
                          dataRowMinHeight: 44,
                          dataRowMaxHeight: 54,
                          columnSpacing: 18,
                          headingRowColor: WidgetStateProperty.all(
                              const Color(0xFFF8F9FB)),
                          columns: const [
                            DataColumn(label: _TH('Product')),
                            DataColumn(label: _TH('Transfer to')),
                            DataColumn(label: _TH('Route / Exec')),
                            DataColumn(label: _TH('Loaded'), numeric: true),
                            DataColumn(label: _TH('Unloaded'), numeric: true),
                            DataColumn(label: _TH('Balance'), numeric: true),
                            DataColumn(label: _TH('Transfer ID')),
                          ],
                          rows: _rows.map(_buildRow).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ── PDF button — always visible at the bottom ─────────────────────
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _downloadPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined,
                  size: 18, color: Color(0xFFDC2626)),
              label: const Text(
                'Download PDF',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626)),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 13),
                side: const BorderSide(color: Color(0xFFDC2626), width: 1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: const Color(0xFFFEF2F2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  DataRow _buildRow(TransferProductRow r) {
    final balColor = r.balance > 0
        ? const Color(0xFF1D4ED8)
        : r.balance < 0
        ? const Color(0xFF991B1B)
        : Colors.grey.shade500;

    return DataRow(cells: [
      DataCell(SizedBox(
        width: 155,
        child: Text(r.productName,
            style: const TextStyle(fontSize: 13),
            overflow: TextOverflow.ellipsis),
      )),
      DataCell(_badge(
        r.transferTo,
        r.transferTo == 'Route'
            ? const Color(0xFFEFF6FF)
            : const Color(0xFFF0FDF4),
        r.transferTo == 'Route'
            ? const Color(0xFF1D4ED8)
            : const Color(0xFF166534),
      )),
      DataCell(Text(r.routeOrExecutive,
          style: const TextStyle(fontSize: 13))),
      DataCell(Text('${r.loadedQty}',
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1D4ED8)))),
      DataCell(Text('${r.unloadedQty}',
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF166534)))),
      DataCell(Text(
        r.balance >= 0 ? '+${r.balance}' : '${r.balance}',
        style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: balColor),
      )),
      DataCell(Text(r.transferId,
          style: TextStyle(
              fontSize: 11, color: Colors.grey.shade500))),
    ]);
  }

  Widget _badge(String text, Color bg, Color fg) => Container(
    padding:
    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12)),
    child: Text(text,
        style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: fg)),
  );

  // ── PDF Download ──────────────────────────────────────────────────────────
  Future<void> _downloadPdf() async {
    final pdf = pw.Document();

    final dateStr = DateFormat('dd MMM yyyy').format(_selectedDate);
    final regionStr = _selectedRegionName ?? '';
    final searchVal = _searchCtrl.text.trim();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Stock Transfer Report',
              style: pw.TextStyle(
                  fontSize: 16, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 4),
            pw.Text(
              'Date: $dateStr   Region: $regionStr'
                  '${searchVal.isNotEmpty ? '   ${_searchMode == 'route' ? 'Route' : 'Executive'}: $searchVal' : ''}',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
            ),
            pw.SizedBox(height: 4),
            pw.Row(children: [
              _pdfSummaryChip('Total Loaded',   '$_totalLoaded'),
              pw.SizedBox(width: 16),
              _pdfSummaryChip('Total Unloaded', '$_totalUnloaded'),
              pw.SizedBox(width: 16),
              _pdfSummaryChip('Balance',        '$_totalBalance'),
            ]),
            pw.SizedBox(height: 8),
            pw.Divider(thickness: 0.5),
          ],
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            border: pw.TableBorder.all(
                color: PdfColors.grey300, width: 0.5),
            headerDecoration:
            const pw.BoxDecoration(color: PdfColors.grey200),
            headerStyle: pw.TextStyle(
                fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellAlignment: pw.Alignment.centerLeft,
            columnWidths: {
              0: const pw.FlexColumnWidth(3),   // Product
              1: const pw.FlexColumnWidth(2),   // Transfer to
              2: const pw.FlexColumnWidth(2),   // Route/Exec
              3: const pw.FlexColumnWidth(1.2), // Loaded
              4: const pw.FlexColumnWidth(1.2), // Unloaded
              5: const pw.FlexColumnWidth(1.2), // Balance
              6: const pw.FlexColumnWidth(2.5), // Transfer ID
            },
            headers: [
              'Product',
              'Transfer to',
              'Route / Exec',
              'Loaded',
              'Unloaded',
              'Balance',
              'Transfer ID',
            ],
            data: _rows.map((r) {
              final bal = r.balance >= 0
                  ? '+${r.balance}'
                  : '${r.balance}';
              return [
                r.productName,
                r.transferTo,
                r.routeOrExecutive,
                '${r.loadedQty}',
                '${r.unloadedQty}',
                bal,
                r.transferId,
              ];
            }).toList(),
            // Color balance cell: blue if positive, red if negative
            cellAlignments: {
              3: pw.Alignment.center,
              4: pw.Alignment.center,
              5: pw.Alignment.center,
            },
            oddRowDecoration:
            const pw.BoxDecoration(color: PdfColors.grey50),
          ),
        ],
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Generated: ${DateFormat('dd MMM yyyy – HH:mm').format(DateTime.now())}',
              style: const pw.TextStyle(
                  fontSize: 8, color: PdfColors.grey500),
            ),
            pw.Text(
              'Page ${context.pageNumber} of ${context.pagesCount}',
              style: const pw.TextStyle(
                  fontSize: 8, color: PdfColors.grey500),
            ),
          ],
        ),
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name:
      'stock_transfer_${DateFormat('yyyyMMdd').format(_selectedDate)}.pdf',
    );
  }

  pw.Widget _pdfSummaryChip(String label, String value) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.RichText(
        text: pw.TextSpan(children: [
          pw.TextSpan(
              text: '$label: ',
              style: const pw.TextStyle(
                  fontSize: 9, color: PdfColors.grey700)),
          pw.TextSpan(
              text: value,
              style: pw.TextStyle(
                  fontSize: 9, fontWeight: pw.FontWeight.bold)),
        ]),
      ),
    );
  }

  Widget _buildHint() => _emptyState(Icons.filter_list_rounded,
      'Select region & date, then tap Generate');

  Widget _buildNoResults() => _emptyState(Icons.inbox_rounded,
      'No approved transfers found for selected filters');

  Widget _emptyState(IconData icon, String msg) => Center(
    child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          Text(msg,
              style: TextStyle(
                  fontSize: 14, color: Colors.grey.shade500),
              textAlign: TextAlign.center),
        ]),
  );
}

// ── Table heading helper ──────────────────────────────────────────────────────
class _TH extends StatelessWidget {
  final String text;
  const _TH(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.w600));
}