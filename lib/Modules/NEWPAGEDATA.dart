// pubspec.yaml  ->  cloud_firestore, excel
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as xl;
import 'package:flutter/material.dart';

// ============ FIXED SETTINGS (ഇവിടെ മാത്രം മാറ്റിയാൽ മതി) ============
const String kBillsCollection = 'BILLS'; // <-- നിങ്ങളുടെ collection പേര്
const String kFixedDate = '2026-10-05'; // ADDED_BY_DATE (yyyy-MM-dd)
const String kFixedRoute = '302'; // ROUTE_NUMBER
const double kVatPct = 5; // FOC / M_FOC ഒഴികെ എല്ലാത്തിനും 5%
// ======================================================================

class SaleRow {
  String docDate = '', postingDate = '', invoice = '', custCode = '';
  String custName = '', item = '', route = '', itemCode = '';
  String mode = '', type = '';
  double qty = 0, price = 0, unitPrice = 0, taxable = 0;
  double vatPct = 0, vat = 0, net = 0;
}

double _n(dynamic v) {
  if (v is num) return v.toDouble();
  return double.tryParse('${v ?? ''}') ?? 0;
}

String _s(dynamic v) => (v ?? '').toString();

String _fmtDate(String addedByDate) {
  // "2026-10-06 15:56:42" -> "06-10-2026"
  final d = addedByDate.split(' ').first.split('-');
  if (d.length != 3) return addedByDate;
  return '${d[2]}-${d[1]}-${d[0]}';
}

String _money(double v) => v == 0 ? '-' : v.toStringAsFixed(2);
String _qty(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toString();

/// ഒരു bill-ൽ നിന്ന് ഓരോ entry-ക്കും ഓരോ row ഉണ്ടാക്കുന്നു
List<SaleRow> buildRows(List<Map<String, dynamic>> bills) {
  final List<SaleRow> out = [];

  for (final b in bills) {
    final String billCat = _s(b['TAX_CATEGORY']).isEmpty
        ? 'EXCLUDING'
        : _s(b['TAX_CATEGORY']);
    final List agreements = List.from(b['AGREEMENTS'] ?? []);
    final bool isReturn = agreements.contains('RETURN');
    final bool isLost = agreements.contains('LOST');
    final List payList = List.from(b['PAYMENT_TYPE'] ?? []);

    // മുഖ്യ payment mode (CARD = CASH, COUPON ഒഴിവാക്കി, empty = CASH)
    String mainMode = 'CASH';
    for (final p in payList) {
      var m = p.toString().toUpperCase();
      if (m == 'CARD') m = 'CASH';
      if (m != 'COUPON') {
        mainMode = m;
        break;
      }
    }

    void add(String item, String code, String mode, String type, double qty,
        double price,
        {String? taxCat, double? vatPct}) {
      // FOC, M_FOC, COUPON (coupon redeem) -> VAT 0
      final bool noVat =
          mode == 'FOC' || mode == 'M_FOC' || mode == 'COUPON';
      final double rate = noVat ? 0 : (vatPct ?? kVatPct);
      final String cat = taxCat ?? billCat;

      double unit = price, taxable, vat, net;
      if (rate == 0) {
        taxable = qty * price;
        vat = 0;
        net = taxable;
      } else if (cat == 'INCLUDING') {
        unit = price / (1 + rate / 100);
        taxable = qty * unit;
        net = qty * price;
        vat = net - taxable;
      } else {
        taxable = qty * price;
        vat = taxable * rate / 100;
        net = taxable + vat;
      }

      final r = SaleRow()
        ..docDate = _fmtDate(_s(b['ADDED_BY_DATE']))
        ..postingDate = '' // NULL
        ..invoice = _s(b['BILL_ID'])
        ..custCode = _s(b['CUSTOMER_CODE'])
        ..custName = _s(b['CUSTOMER_NAME'])
        ..item = item
        ..route = _s(b['ROUTE_NUMBER'])
        ..itemCode = code
        ..mode = mode
        ..type = type
        ..qty = qty
        ..price = price
        ..unitPrice = unit
        ..taxable = taxable
        ..vatPct = rate
        ..vat = vat
        ..net = net;
      out.add(r);
    }

    final Map<String, dynamic> fg = b['FIVE_GALLON_BOTTLE'] is Map
        ? Map<String, dynamic>.from(b['FIVE_GALLON_BOTTLE'])
        : {};
    final String fgCode = _s(fg['ITEM_CODE']);
    const fgName = 'FIVE_GALLON_BOTTLE';

    // ---------- FOC / M_FOC ----------
    final double foc = _n(b['FOC_BOTTLES']);
    if (foc > 0) add(fgName, fgCode, 'FOC', 'Sale', foc, 0);
    final double mFoc = _n(b['M_FOC_BOTTLES']);
    if (mFoc > 0) add(fgName, fgCode, 'M_FOC', 'Sale', mFoc, 0);

    // ---------- FIVE GALLON (sale + coupon redeem) ----------
    final List couponDetails = List.from(b['COUPON_DETAILS'] ?? []);
    double couponCount = 0;
    for (final c in couponDetails) {
      if (c is! Map) continue;
      final double cnt = _n(c['redeemed_count']);
      if (cnt <= 0) continue;
      couponCount += cnt;
      final name = _s(c['coupon_name']).trim();
      add(name.isNotEmpty ? '$fgName ($name)' : fgName, fgCode,
          'COUPON', 'Facility', cnt, _n(c['leaf_price']),
          taxCat: 'EXCLUDING');
    }

    final double filled = _n(b['FILLED_FIVE_GALLON_BOTTLE']);
    final double custPrice = _n(b['CUSTOMER_PRICE']);
    final double paidQty = filled - couponCount;
    if (paidQty > 0 && custPrice > 0) {
      add(fgName, fgCode, mainMode, 'Sale', paidQty, custPrice);
    }

    // ---------- DEPOSIT ----------
    final double depQty = _n(fg['DEPOSIT']);
    final double depPrice = _n(fg['DEPOSIT_PRICE']) > 0
        ? _n(fg['DEPOSIT_PRICE'])
        : 20.0;
    if (depQty > 0 && !isReturn && !isLost) {
      add('FIVE GALLON BOTTLE (DEPOSIT)', fgCode, mainMode, 'Sale', depQty,
          depPrice);
    }

    // ---------- FACILITY (five gallon) ----------
    final double facQty = _n(fg['FACILITY']);
    if (facQty > 0 && !isReturn && !isLost) {
      add('FIVE_GALLON_BOTTLE (FACILITY)', fgCode, mainMode, 'Facility',
          facQty, 0);
    }

    // ---------- PRODUCTS ----------
    if (b['PRODUCTS'] is Map) {
      final products = Map<String, dynamic>.from(b['PRODUCTS']);
      for (final e in products.entries) {
        final p = e.value;
        if (p is! Map || p['NAME'] == null) continue;
        final name = _s(p['NAME']);
        final code = _s(p['ITEM_CODE']);
        final qty = _n(p['QUANTITY']);
        final price = _n(p['PRICE']);
        final plan = _s(p['PLAN']).toUpperCase();
        final cat = _s(p['PRODUCT_VAT_CATEGORY']).isEmpty
            ? billCat
            : _s(p['PRODUCT_VAT_CATEGORY']);
        final category = _s(p['CATEGORY']).toLowerCase();

        if (_s(p['AGREEMENT_TYPE']) == 'LOST') continue;
        if (plan == 'FACILITY' && (isReturn || isLost)) continue;

        final pFoc = _n(p['FOC']);
        if (pFoc > 0 && (category == 'pet bottles' || category == 'others')) {
          add(name, code, 'FOC', 'Sale', pFoc, 0);
        }
        if (qty <= 0) continue;
        if (_s(p['PRODUCT_STATUS']) == 'COUPON_PRODUCT') continue;

        if (plan == 'FACILITY') {
          add(name, code, 'FACILITY', 'Facility', qty, 0);
        } else {
          add(name, code, mainMode, 'Sale', qty, price, taxCat: cat);
        }
      }
    }

    // ---------- COUPON BOOK SALE ----------
    if (b['COUPON_DATA'] is Map) {
      final cd = Map<String, dynamic>.from(b['COUPON_DATA']);
      for (final e in cd.entries) {
        final c = e.value;
        if (c is! Map) continue;
        final qty = _n(c['QUANTITY']);
        final price = _n(c['PRICE']);
        if (qty <= 0 || price <= 0) continue;
        final name = _s(c['NAME']).trim().isEmpty ? e.key : _s(c['NAME']).trim();
        add('COUPON SALE: $name', _s(c['ITEM_CODE']), mainMode, 'Sale', qty,
            price);
      }
    }

    // ---------- LOST (bill-ന്റെ ഉള്ളിൽ) ----------
    if (isLost) {
      final lf = _n(fg['FACILITY']);
      if (lf > 0) {
        add('FIVE_GALLON_BOTTLE (FACILITY) - LOST', fgCode, 'CASH', 'Sale', lf,
            20,
            taxCat: 'EXCLUDING');
      }
      final ld = _n(fg['DEPOSIT']);
      if (ld > 0) {
        add('FIVE_GALLON_BOTTLE (DEPOSIT) - LOST', fgCode, 'CASH', 'Sale', ld,
            0);
      }
      if (b['PRODUCTS'] is Map) {
        final products = Map<String, dynamic>.from(b['PRODUCTS']);
        for (final e in products.entries) {
          final p = e.value;
          if (p is Map &&
              p['NAME'] != null &&
              _s(p['AGREEMENT_TYPE']) == 'LOST') {
            final qty = _n(p['QUANTITY']);
            final price = _n(p['PRICE']);
            if (qty > 0 && price > 0) {
              add('${_s(p['NAME'])} - LOST', _s(p['ITEM_CODE']), 'CASH',
                  'Sale', qty, price,
                  taxCat: 'EXCLUDING');
            }
          }
        }
      }
    }
  }
  return out;
}

// ======================= PAGE =======================
class DayRouteSalesPage extends StatefulWidget {
  const DayRouteSalesPage({super.key});

  @override
  State<DayRouteSalesPage> createState() => _DayRouteSalesPageState();
}

class _DayRouteSalesPageState extends State<DayRouteSalesPage> {
  List<SaleRow> _rows = [];
  bool _loading = true;
  String? _error;

  final _vCtrl = ScrollController();
  final _hCtrl = ScrollController();

  static const _headers = [
    'S.No',
    'Document Date',
    'Posting Date',
    'Invoice no',
    'Customer Code',
    'Customer Name',
    'Item Name',
    'Route Code',
    'Item Code',
    'Mode of Payment',
    'Sale/ Facility',
    'Qty',
    'Price',
    'Unit Price',
    'Taxable Amount',
    'VAT%',
    'VAT Amount',
    'Net',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _vCtrl.dispose();
    _hCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // date range മാത്രം query (composite index വേണ്ട) - route client-ൽ filter
      final snap = await FirebaseFirestore.instance
          .collection(kBillsCollection)
          .where('ADDED_BY_DATE',
          isGreaterThanOrEqualTo: '$kFixedDate 00:00:00')
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: '$kFixedDate 23:59:59')
          .get();

      final bills = snap.docs
          .map((d) => d.data())
          .where((m) => _s(m['ROUTE_NUMBER']) == kFixedRoute)
          .where((m) => const ['SALESMAN', 'DRIVER']
          .contains(_s(m['ADDED_BY_DESIGNATION']).toUpperCase()))
          .toList()
        ..sort((a, b) =>
            _n(a['ADDED_BY_DATE_MILLIS']).compareTo(_n(b['ADDED_BY_DATE_MILLIS'])));

      setState(() {
        _rows = buildRows(bills);
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  // ---------------- EXCEL ----------------
  void _exportExcel() {
    if (_rows.isEmpty) return;
    final excel = xl.Excel.createExcel();
    final sheet = excel['Sheet1'];

    final headStyle = xl.CellStyle(
      bold: true,
      backgroundColorHex: '#BBDEFB',
    );

    for (int c = 0; c < _headers.length; c++) {
      final cell = sheet.cell(
          xl.CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 0));
      cell.value = _headers[c];
      cell.cellStyle = headStyle;
    }

    for (int i = 0; i < _rows.length; i++) {
      final r = _rows[i];
      final values = <dynamic>[
        i + 1,
        r.docDate,
        r.postingDate,
        r.invoice,
        r.custCode,
        r.custName,
        r.item,
        r.route,
        r.itemCode,
        r.mode,
        r.type,
        r.qty,
        r.price,
        double.parse(r.unitPrice.toStringAsFixed(2)),
        double.parse(r.taxable.toStringAsFixed(2)),
        r.vatPct,
        double.parse(r.vat.toStringAsFixed(2)),
        double.parse(r.net.toStringAsFixed(2)),
      ];
      for (int c = 0; c < values.length; c++) {
        sheet
            .cell(xl.CellIndex.indexByColumnRow(
            columnIndex: c, rowIndex: i + 1))
            .value = values[c];
      }
    }

    // TOTAL row
    final tr = _rows.length + 1;
    sheet
        .cell(xl.CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: tr))
        .value = 'TOTAL:';
    sheet
        .cell(xl.CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: tr))
        .value = double.parse(_totalNet.toStringAsFixed(2));

    const widths = [6.0, 14.0, 14.0, 28.0, 14.0, 22.0, 38.0, 11.0, 16.0, 16.0,
      13.0, 8.0, 9.0, 11.0, 15.0, 8.0, 12.0, 11.0];
    for (int c = 0; c < widths.length; c++) {
      sheet.setColWidth(c, widths[c]);
    }

    excel.save(fileName: 'Sales_${kFixedRoute}_$kFixedDate.xlsx');
  }

  double get _totalNet => _rows.fold(0.0, (s, r) => s + r.net);
  double get _totalTaxable => _rows.fold(0.0, (s, r) => s + r.taxable);
  double get _totalVat => _rows.fold(0.0, (s, r) => s + r.vat);

  // ---------------- UI ----------------
  DataColumn _col(String t, {bool right = false}) => DataColumn(
    numeric: right,
    label: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
  );

  Widget _table() {
    const bold = TextStyle(fontWeight: FontWeight.bold, fontSize: 15);
    return DataTable(
      headingRowColor: WidgetStateProperty.all(Colors.blue.shade100),
      columnSpacing: 28,
      dataRowMinHeight: 36,
      dataRowMaxHeight: 40,
      columns: [
        _col(_headers[0]),
        _col(_headers[1]),
        _col(_headers[2]),
        _col(_headers[3]),
        _col(_headers[4]),
        _col(_headers[5]),
        _col(_headers[6]),
        _col(_headers[7]),
        _col(_headers[8]),
        _col(_headers[9]),
        _col(_headers[10]),
        _col(_headers[11], right: true),
        _col(_headers[12], right: true),
        _col(_headers[13], right: true),
        _col(_headers[14], right: true),
        _col(_headers[15], right: true),
        _col(_headers[16], right: true),
        _col(_headers[17], right: true),
      ],
      rows: [
        for (int i = 0; i < _rows.length; i++)
          DataRow(cells: [
            DataCell(Text('${i + 1}')),
            DataCell(Text(_rows[i].docDate)),
            DataCell(Text(_rows[i].postingDate)),
            DataCell(Text(_rows[i].invoice)),
            DataCell(Text(_rows[i].custCode)),
            DataCell(Text(_rows[i].custName)),
            DataCell(SizedBox(width: 280, child: Text(_rows[i].item))),
            DataCell(Text(_rows[i].route)),
            DataCell(Text(_rows[i].itemCode)),
            DataCell(Text(_rows[i].mode)),
            DataCell(Text(_rows[i].type)),
            DataCell(Text(_qty(_rows[i].qty))),
            DataCell(Text(_money(_rows[i].price))),
            DataCell(Text(_money(_rows[i].unitPrice))),
            DataCell(Text(_money(_rows[i].taxable))),
            DataCell(Text(_qty(_rows[i].vatPct))),
            DataCell(Text(_money(_rows[i].vat))),
            DataCell(Text(_money(_rows[i].net))),
          ]),
        DataRow(
          color: WidgetStateProperty.all(Colors.white),
          cells: [
            for (int i = 0; i < 14; i++) const DataCell(Text('')),
            const DataCell(Text('TOTAL:', style: bold)),
            DataCell(Text(_totalTaxable.toStringAsFixed(2), style: bold)),
            DataCell(Text(_totalVat.toStringAsFixed(2), style: bold)),
            DataCell(Text(_totalNet.toStringAsFixed(2), style: bold)),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sales  |  Route $kFixedRoute  |  $kFixedDate'),
        actions: [
          IconButton(
              tooltip: 'Refresh',
              onPressed: _load,
              icon: const Icon(Icons.refresh)),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: _rows.isEmpty ? null : _exportExcel,
              icon: const Icon(Icons.download),
              label: const Text('Download Excel'),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Text('Error: $_error'))
          : _rows.isEmpty
          ? const Center(child: Text('No sales found.'))
          : Scrollbar(
        controller: _vCtrl,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: _vCtrl,
          child: Scrollbar(
            controller: _hCtrl,
            thumbVisibility: true,
            notificationPredicate: (n) => n.depth == 0,
            child: SingleChildScrollView(
              controller: _hCtrl,
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: _table(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}