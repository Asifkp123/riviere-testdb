import 'package:excel/excel.dart';
import 'package:intl/intl.dart';

class CashierSalesExcelHelper {
  /// 1. Export Total Sales Amount
  static Future<void> exportTotalSalesAmountExcel(
      List<Map<String, dynamic>> totalSalesProductsHistory) async {
    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        ..value = 'Total Sales Amount Report'
        ..cellStyle = CellStyle(bold: true, fontSize: 14);

      // Date
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        ..value = 'Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}';

      // Header Row (Row index 3)
      final headers = ['Sl No', 'Product', 'Count', 'Total Amount'];
      for (int c = 0; c < headers.length; c++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3))
          ..value = headers[c]
          ..cellStyle = CellStyle(bold: true);
      }

      int rowIndex = 4;
      for (int i = 0; i < totalSalesProductsHistory.length; i++) {
        final row = totalSalesProductsHistory[i];
        final bool isTotal = row["name"] == "Total";
        final bool isFOC = row["name"] == "FOC Bottles";
        final bool isMFOC = row["name"] == "M-FOC Bottles";
        final bool isPetBottleFOC = row['isFocItem'] == true;

        String slNo = isTotal ? '' : '${i + 1}';
        String productName = (row['name'] ?? '').toString();
        dynamic count = row['count'] ?? 0;
        String amountText;

        if (isFOC) {
          amountText = 'FOC';
        } else if (isMFOC) {
          amountText = 'M-FOC';
        } else if (isPetBottleFOC) {
          amountText = 'FOC';
        } else {
          double totalAmt = (row['totalAmount'] ?? 0.0) is num
              ? (row['totalAmount'] as num).toDouble()
              : 0.0;
          amountText = '${totalAmt.toStringAsFixed(2)} AED';
        }

        CellStyle rowStyle = isTotal ? CellStyle(bold: true) : CellStyle();

        sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          ..value = slNo
          ..cellStyle = rowStyle;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
          ..value = productName
          ..cellStyle = rowStyle;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
          ..value = count
          ..cellStyle = rowStyle;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
          ..value = amountText
          ..cellStyle = rowStyle;

        rowIndex++;

        // Details list under main row if present
        List details = (row['details'] ?? []).where((d) {
          final qty = (d['quantity'] ?? d['deposit'] ?? 0);
          final amount = (d['amount'] ?? 0);
          final unitPrice = (d['unitPrice'] ?? 0);
          return (qty > 0 || amount > 0) && (unitPrice > 0 || amount > 0);
        }).toList();

        if (details.isNotEmpty && !isFOC && !isMFOC && !isPetBottleFOC) {
          details.sort((a, b) {
            bool aHasCoupon = a['couponName'] != null &&
                a['couponName'].toString().trim().isNotEmpty;
            bool bHasCoupon = b['couponName'] != null &&
                b['couponName'].toString().trim().isNotEmpty;
            if (!aHasCoupon && bHasCoupon) return -1;
            if (aHasCoupon && !bHasCoupon) return 1;
            return 0;
          });

          for (int dIdx = 0; dIdx < details.length; dIdx++) {
            var d = details[dIdx];
            String qtyStr = d['couponName'] != null &&
                    d['couponName'].toString().isNotEmpty
                ? '${d['quantity'] ?? d['deposit'] ?? "-"} (${d['couponName']})'
                : '${d['quantity'] ?? d['deposit'] ?? "-"}';
            double uPrice = (d['unitPrice'] ?? 0).toDouble();
            double dAmt = (d['amount'] ?? 0).toDouble();

            sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex)).value = '';
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex)).value = '   Detail #${dIdx + 1}: Qty $qtyStr';
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex)).value = '${uPrice.toStringAsFixed(2)} AED / unit';
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex)).value = '${dAmt.toStringAsFixed(2)} AED';

            rowIndex++;
          }
        }
      }

      excel.save(
          fileName:
              'Total_Sales_Amount_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx');
    } catch (e) {
      print('Error exporting Total Sales Amount excel: $e');
    }
  }

  /// 2. Export Sales By Cash
  static Future<void> exportSalesByCashExcel(
      List<Map<String, dynamic>> salesList) async {
    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        ..value = 'Sales By Cash Report'
        ..cellStyle = CellStyle(bold: true, fontSize: 14);

      // Date
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        ..value = 'Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}';

      // Headers
      final headers = [
        'SL No.',
        'Customer Name',
        'Route',
        'Mobile number',
        'Customer Code',
        'Product',
        'Price (AED)',
        'Qty',
        'Amount (AED)',
        'Time'
      ];
      for (int c = 0; c < headers.length; c++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3))
          ..value = headers[c]
          ..cellStyle = CellStyle(bold: true);
      }

      int rowIndex = 4;
      final DateFormat outputTimeFormat = DateFormat('hh:mm a');

      for (int index = 0; index < salesList.length; index++) {
        final row = salesList[index];
        List<Map<String, dynamic>> productList = [];
        if (row['products'] != null && row['products'] is List) {
          productList = List<Map<String, dynamic>>.from(row['products']);
        }
        if (productList.isEmpty) {
          productList.add({'productName': '', 'price': 0.0, 'qty': 0});
        }

        for (int i = 0; i < productList.length; i++) {
          final product = productList[i];
          final String slNo = i == 0 ? '${index + 1}' : '';
          final String custName = i == 0 ? (row['customer name'] ?? '').toString() : '';
          final String route = i == 0 ? (row['route'] ?? '').toString() : '';
          final String phone = i == 0 ? (row['customer phone'] ?? '').toString() : '';
          final String custId = i == 0 ? (row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString() : '';
          final String prodName = (product['productName'] ?? '').toString();
          final String price = (product['price'] ?? 0).toStringAsFixed(2);
          final String qty = (product['qty'] ?? 0).toString();
          final String totalAmt = i == 0
              ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED'
              : '';
          String timeStr = '';
          if (i == 0) {
            if (row['time'] is DateTime) {
              timeStr = outputTimeFormat.format(row['time']);
            } else if (row['time'] != null) {
              timeStr = row['time'].toString();
            }
          }

          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex)).value = slNo;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex)).value = custName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex)).value = route;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex)).value = phone;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex)).value = custId;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex)).value = prodName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex)).value = price;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: rowIndex)).value = qty;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: rowIndex)).value = totalAmt;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: rowIndex)).value = timeStr;

          rowIndex++;
        }
      }

      excel.save(
          fileName:
              'Sales_By_Cash_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx');
    } catch (e) {
      print('Error exporting Sales By Cash excel: $e');
    }
  }

  /// 3. Export Sales By Card
  static Future<void> exportSalesByCardExcel(
      List<Map<String, dynamic>> salesList) async {
    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        ..value = 'Sales By Card Report'
        ..cellStyle = CellStyle(bold: true, fontSize: 14);

      // Date
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        ..value = 'Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}';

      // Headers
      final headers = [
        'SL No.',
        'Customer Name',
        'Route',
        'Mobile number',
        'Customer Code',
        'Product',
        'Price (AED)',
        'Qty',
        'Amount (AED)',
        'Payment Method',
        'Time'
      ];
      for (int c = 0; c < headers.length; c++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3))
          ..value = headers[c]
          ..cellStyle = CellStyle(bold: true);
      }

      int rowIndex = 4;

      for (int index = 0; index < salesList.length; index++) {
        final row = salesList[index];
        List<Map<String, dynamic>> productList = [];
        if (row['products'] != null && row['products'] is List) {
          productList = List<Map<String, dynamic>>.from(row['products']);
        }
        if (productList.isEmpty) {
          productList.add({'productName': '-', 'price': 0.0, 'qty': 0});
        }

        String cardType = '';
        void checkAndSet(dynamic val) {
          if (cardType.isNotEmpty) return;
          if (val == null) return;
          if (val is Map) {
            final t = val['TYPE'] ?? val['type'] ?? val['NAME'] ?? val['name'];
            if (t != null && t.toString().trim().isNotEmpty) {
              cardType = t.toString().trim();
            }
          } else if (val.toString().trim().isNotEmpty && val.toString().trim() != '-') {
            cardType = val.toString().trim();
          }
        }

        checkAndSet(row['cardType']);
        checkAndSet(row['card_type']);
        checkAndSet(row['CARD_TYPE']);
        checkAndSet(row['paymentMethod']);
        checkAndSet(row['payment_method']);
        checkAndSet(row['PAYMENT_METHOD']);
        checkAndSet(row['cardPaymentType']);
        checkAndSet(row['card_payment_type']);
        checkAndSet(row['bankType']);
        checkAndSet(row['BANK_TYPE']);
        checkAndSet(row['type']);
        checkAndSet(row['TYPE']);

        for (int i = 0; i < productList.length; i++) {
          final product = productList[i];
          final String slNo = i == 0 ? '${index + 1}' : '';
          final String custName = i == 0 ? (row['customer name'] ?? '').toString() : '';
          final String route = i == 0 ? (row['route'] ?? '').toString() : '';
          final String phone = i == 0 ? (row['customer phone'] ?? '').toString() : '';
          final String custId = i == 0 ? (row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString() : '';
          final String prodName = (product['productName'] ?? '-').toString();
          final String price = (product['price'] ?? 0).toStringAsFixed(2);
          final String qty = (product['qty'] ?? 0).toString();
          final String totalAmt = i == 0
              ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED'
              : '';
          final String paymentMethodStr = i == 0 ? (cardType.isNotEmpty ? cardType : '-') : '';
          final String timeStr = i == 0 ? (row['time']?.toString() ?? '') : '';

          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex)).value = slNo;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex)).value = custName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex)).value = route;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex)).value = phone;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex)).value = custId;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex)).value = prodName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex)).value = price;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: rowIndex)).value = qty;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: rowIndex)).value = totalAmt;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: rowIndex)).value = paymentMethodStr;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: rowIndex)).value = timeStr;

          rowIndex++;
        }
      }

      excel.save(
          fileName:
              'Sales_By_Card_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx');
    } catch (e) {
      print('Error exporting Sales By Card excel: $e');
    }
  }

  /// 4. Export Corporate Customers
  static Future<void> exportCorporateCustomersExcel(
      List<Map<String, dynamic>> salesList) async {
    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        ..value = 'Corporate Customers Report'
        ..cellStyle = CellStyle(bold: true, fontSize: 14);

      // Date
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        ..value = 'Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}';

      // Headers
      final headers = [
        'SL No.',
        'Customer Name',
        'Mobile number',
        'Customer Code',
        'Product',
        'Price (AED)',
        'Qty',
        'Amount (AED)',
        'Time'
      ];
      for (int c = 0; c < headers.length; c++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3))
          ..value = headers[c]
          ..cellStyle = CellStyle(bold: true);
      }

      int rowIndex = 4;

      for (int index = 0; index < salesList.length; index++) {
        final row = salesList[index];
        List<Map<String, dynamic>> productList = [];
        if (row['products'] != null && row['products'] is List) {
          productList = List<Map<String, dynamic>>.from(row['products']);
        }
        if (productList.isEmpty) {
          productList.add({'productName': '-', 'price': 0.0, 'qty': 0});
        }

        for (int i = 0; i < productList.length; i++) {
          final product = productList[i];
          final String slNo = i == 0 ? '${index + 1}' : '';
          final String custName = i == 0 ? (row['customer name'] ?? '').toString() : '';
          final String phone = i == 0 ? (row['customer phone'] ?? '').toString() : '';
          final String custId = i == 0 ? (row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString() : '';
          final String prodName = (product['productName'] ?? '-').toString();
          final String price = (product['price'] ?? 0).toStringAsFixed(2);
          final String qty = (product['qty'] ?? 0).toString();
          final String totalAmt = i == 0
              ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED'
              : '';
          final String timeStr = i == 0 ? (row['time']?.toString() ?? '') : '';

          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex)).value = slNo;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex)).value = custName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex)).value = phone;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex)).value = custId;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex)).value = prodName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIndex)).value = price;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIndex)).value = qty;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: rowIndex)).value = totalAmt;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: rowIndex)).value = timeStr;

          rowIndex++;
        }
      }

      excel.save(
          fileName:
              'Corporate_Customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx');
    } catch (e) {
      print('Error exporting Corporate Customers excel: $e');
    }
  }

  /// 5. Export Sales By Online
  static Future<void> exportSalesByOnlineExcel(
      List<Map<String, dynamic>> salesList) async {
    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];

      // Title
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        ..value = 'Online Payments Report'
        ..cellStyle = CellStyle(bold: true, fontSize: 14);

      // Date
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
          'Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}';

      // Headers
      final headers = [
        'SL No.',
        'Customer Name',
        'Route',
        'Mobile number',
        'Customer Code',
        'Product',
        'Price (AED)',
        'Qty',
        'Amount (AED)',
        'Payment Method',
        'Reference Code',
        'Confirmed Reference Code',
        'Payment Status',
        'Time'
      ];
      for (int c = 0; c < headers.length; c++) {
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: 3))
          ..value = headers[c]
          ..cellStyle = CellStyle(bold: true);
      }

      int rowIndex = 4;
      final DateFormat outputTimeFormat = DateFormat('hh:mm a');

      for (int index = 0; index < salesList.length; index++) {
        final row = salesList[index];
        List<Map<String, dynamic>> productList = [];
        if (row['products'] != null && row['products'] is List) {
          productList = List<Map<String, dynamic>>.from(row['products']);
        }
        if (productList.isEmpty) {
          productList.add({'productName': '-', 'price': 0.0, 'qty': 0});
        }

        String referenceCode = '';
        void checkAndSetRef(dynamic val) {
          if (referenceCode.isNotEmpty) return;
          if (val == null) return;
          final s = val.toString().trim();
          if (s.isNotEmpty &&
              s.toLowerCase() != 'null' &&
              s.toLowerCase() != 'unknown' &&
              s != '-') {
            referenceCode = s;
          }
        }

        checkAndSetRef(row['REFERENCE_CODE']);
        checkAndSetRef(row['reference_code']);
        checkAndSetRef(row['referenceCode']);
        checkAndSetRef(row['PAYMENT_REFERENCE']);
        checkAndSetRef(row['REFERENCE_NO']);
        checkAndSetRef(row['REF_CODE']);
        checkAndSetRef(row['ref_code']);

        String confirmedReferenceCode = '';
        void checkAndSetConfirmedRef(dynamic val) {
          if (confirmedReferenceCode.isNotEmpty) return;
          if (val == null) return;
          final s = val.toString().trim();
          if (s.isNotEmpty &&
              s.toLowerCase() != 'null' &&
              s.toLowerCase() != 'unknown' &&
              s != '-') {
            confirmedReferenceCode = s;
          }
        }

        checkAndSetConfirmedRef(row['CONFIRMED_REFERENCE_CODE']);
        checkAndSetConfirmedRef(row['confirmed_reference_code']);
        checkAndSetConfirmedRef(row['confirmedReferenceCode']);
        checkAndSetConfirmedRef(row['CONFIRMED_REF_CODE']);
        checkAndSetConfirmedRef(row['confirmed_ref_code']);
        checkAndSetConfirmedRef(row['CONFIRMED_REFERENCE_NO']);
        checkAndSetConfirmedRef(row['confirmed_reference_no']);

        String paymentStatus = '';
        void checkAndSetStatus(dynamic val) {
          if (paymentStatus.isNotEmpty) return;
          if (val == null) return;
          final s = val.toString().trim();
          if (s.isNotEmpty &&
              s.toLowerCase() != 'null' &&
              s.toLowerCase() != 'unknown' &&
              s != '-') {
            paymentStatus = s;
          }
        }

        final method = (row['paymentMethod'] ?? row['payment_method'] ?? '')
            .toString()
            .toUpperCase();
        if (method.contains('LINK')) {
          checkAndSetStatus(row['PAYMENT_LINK_STATUS']);
          checkAndSetStatus(row['paymentLinkStatus']);
        } else if (method.contains('BANK') || method.contains('TRANSFER')) {
          checkAndSetStatus(row['BANK_TRANSFER_STATUS']);
          checkAndSetStatus(row['bankTransferStatus']);
        }
        checkAndSetStatus(row['paymentStatus']);
        checkAndSetStatus(row['PAYMENT_STATUS']);
        checkAndSetStatus(row['PAYMENT_LINK_STATUS']);
        checkAndSetStatus(row['BANK_TRANSFER_STATUS']);
        checkAndSetStatus(row['paymentLinkStatus']);
        checkAndSetStatus(row['bankTransferStatus']);
        checkAndSetStatus(row['STATUS']);
        checkAndSetStatus(row['status']);

        for (int i = 0; i < productList.length; i++) {
          final product = productList[i];
          final String slNo = i == 0 ? '${index + 1}' : '';
          final String custName =
              i == 0 ? (row['customer name'] ?? '').toString() : '';
          final String route = i == 0 ? (row['route'] ?? '').toString() : '';
          final String phone =
              i == 0 ? (row['customer phone'] ?? '').toString() : '';
          final String custCode = i == 0
              ? (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '')
                          .toString()
                          .trim()
                          .isNotEmpty)
                  ? (row['customer code'] ?? row['CUSTOMER_CODE'])
                      .toString()
                      .trim()
                  : '-')
              : '';
          final String prodName = (product['productName'] ?? '-').toString();
          final String price = (product['price'] ?? 0).toStringAsFixed(2);
          final String qty = (product['qty'] ?? 0).toString();
          final String totalAmt = i == 0
              ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED'
              : '';
          final String paymentMethodStr =
              i == 0 ? (row['paymentMethod'] ?? '').toString() : '';
          final String refCodeStr =
              i == 0 ? (referenceCode.isNotEmpty ? referenceCode : '-') : '';
          final String confirmedRefCodeStr = i == 0
              ? (confirmedReferenceCode.isNotEmpty
                  ? confirmedReferenceCode
                  : '-')
              : '';
          final String statusStr =
              i == 0 ? (paymentStatus.isNotEmpty ? paymentStatus : '-') : '';

          String timeStr = '';
          if (i == 0) {
            final timeVal = row['time'];
            if (timeVal == null) {
              timeStr = '';
            } else if (timeVal is DateTime) {
              timeStr = outputTimeFormat.format(timeVal);
            } else if (timeVal.runtimeType.toString() == 'Timestamp') {
              try {
                timeStr =
                    outputTimeFormat.format((timeVal as dynamic).toDate());
              } catch (_) {
                timeStr = timeVal.toString();
              }
            } else if (timeVal is String) {
              if (timeVal.trim().isEmpty) {
                timeStr = '';
              } else {
                final parsed = DateTime.tryParse(timeVal);
                if (parsed != null) {
                  timeStr = outputTimeFormat.format(parsed);
                } else {
                  timeStr = timeVal;
                }
              }
            } else {
              timeStr = timeVal.toString();
            }
          }

          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 0, rowIndex: rowIndex))
              .value = slNo;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 1, rowIndex: rowIndex))
              .value = custName;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 2, rowIndex: rowIndex))
              .value = route;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 3, rowIndex: rowIndex))
              .value = phone;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 4, rowIndex: rowIndex))
              .value = custCode;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 5, rowIndex: rowIndex))
              .value = prodName;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 6, rowIndex: rowIndex))
              .value = price;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 7, rowIndex: rowIndex))
              .value = qty;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 8, rowIndex: rowIndex))
              .value = totalAmt;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 9, rowIndex: rowIndex))
              .value = paymentMethodStr;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 10, rowIndex: rowIndex))
              .value = refCodeStr;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 11, rowIndex: rowIndex))
              .value = confirmedRefCodeStr;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 12, rowIndex: rowIndex))
              .value = statusStr;
          sheet.cell(CellIndex.indexByColumnRow(
                  columnIndex: 13, rowIndex: rowIndex))
              .value = timeStr;

          rowIndex++;
        }
      }

      excel.save(
          fileName:
              'Sales_By_Online_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx');
    } catch (e) {
      print('Error exporting Sales By Online excel: $e');
    }
  }
}

