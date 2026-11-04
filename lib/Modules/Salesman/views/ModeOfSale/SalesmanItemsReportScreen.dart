import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/saleReportScreenController.dart';

class SalesmanItemsReportScreen extends StatelessWidget {
  final String userId;
  const SalesmanItemsReportScreen({super.key, required this.userId});

  String _qty(num v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

  // chip colors per mode: [background, text]
  List<Color> _modeColors(String mode) {
    switch (mode.toUpperCase()) {
      case 'CASH':
        return [Colors.green.shade50, Colors.green.shade800];
      case 'ONLINE':
        return [Colors.blue.shade50, Colors.blue.shade800];
      case 'CREDIT':
        return [Colors.orange.shade50, Colors.orange.shade900];
      case 'COUPON':
        return [Colors.purple.shade50, Colors.purple.shade700];
      case 'FOC':
      case 'M_FOC':
        return [Colors.red.shade50, Colors.red.shade700];
      case 'FACILITY':
        return [Colors.teal.shade50, Colors.teal.shade800];
      default:
        return [Colors.grey.shade200, Colors.grey.shade800];
    }
  }

  Widget _header() {
    const style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: Colors.black87,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border(bottom: BorderSide(color: Colors.blue.shade100)),
      ),
      child: const Row(
        children: [
          Expanded(flex: 5, child: Text('Item Name', style: style)),
          Expanded(
              flex: 3,
              child: Text('Mode', style: style, textAlign: TextAlign.center)),
          Expanded(
              flex: 2,
              child: Text('Qty', style: style, textAlign: TextAlign.center)),
          Expanded(
              flex: 3,
              child: Text('Net', style: style, textAlign: TextAlign.right)),
        ],
      ),
    );
  }

  Widget _row(Map<String, dynamic> r, bool isLast) {
    final String item = r['item'].toString();
    final String mode = r['mode'].toString();
    final double net = (r['net'] as num).toDouble();
    final colors = _modeColors(mode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Text(
                item,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: colors[0],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    mode,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: colors[1],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _qty(r['qty'] as num),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              net == 0 ? '-' : net.toStringAsFixed(2),
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Colors.blue.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Report',
        fontSize: 16,
        fontWeight: wt600,
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Consumer<SaleReportScreenProvider>(
          builder: (context, pro, child) {
            final rows = pro.salesmanItemRows;

            if (rows.isEmpty) {
              return const Center(
                child: Text(
                  'No sold items found for today.',
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                ),
              );
            }

            return Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _header(),
                        Flexible(
                          child: ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            itemCount: rows.length,
                            itemBuilder: (context, i) => _row(rows[i], i == rows.length - 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}