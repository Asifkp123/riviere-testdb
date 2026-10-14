import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';

// ignore: camel_case_types
class StockTransferContainer_Widget extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final int filledCount;
  final int emptyCount;
  final List<Map<String, String>> items;

  const StockTransferContainer_Widget({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    required this.filledCount,
    required this.emptyCount,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (title != null) // Check if title is not null
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleFilled_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Filled',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Text_Widget(
                    text: filledCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleEmpty_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Empty',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Text_Widget(
                    text: emptyCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Wrap(
            spacing: 5, // Horizontal spacing between items
            runSpacing: 5, // Vertical spacing between rows
            children: items.map((item) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: '${item['label']} ${item['count']}',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              );
            }).toList(),
          ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}
class StockTransferContainer_Widget_Coupon extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final List<dynamic>? items;
  final Widget? child;

  const StockTransferContainer_Widget_Coupon({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    this.items,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (title != null) // Check if title is not null
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          if (child != null)
            child!
          else if (items != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items!.map((item) {
                return _CouponTransferItemWidget(item: item);
              }).toList(),
            ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}

class _CouponTransferItemWidget extends StatefulWidget {
  final dynamic item;
  const _CouponTransferItemWidget({required this.item});

  @override
  State<_CouponTransferItemWidget> createState() =>
      _CouponTransferItemWidgetState();
}

class _CouponTransferItemWidgetState extends State<_CouponTransferItemWidget> {
  bool isExpanded = false;
  List<String> _fetchedBooks = [];
  String? _fetchedStartBook;
  String? _fetchedEndBook;
  String? _fetchedSeries;

  @override
  void initState() {
    super.initState();
    _checkAndFetch();
  }

  void _checkAndFetch() async {
    final item = widget.item;
    if (item is! Map) return;

    List<String> books = _extractBooks(item);
    String? startBook =
        item['startBookNumber']?.toString() ??
        item['startBook']?.toString() ??
        item['START_BOOK']?.toString() ??
        item['START_BOOK_NUMBER']?.toString();
    String? endBook =
        item['endBookNumber']?.toString() ??
        item['endBook']?.toString() ??
        item['END_BOOK']?.toString() ??
        item['END_BOOK_NUMBER']?.toString();

    if (books.isEmpty && (startBook == null || startBook.isEmpty) && item['transferId'] != null) {
      final String tId = item['transferId'].toString();
      if (tId.isNotEmpty) {
        try {
          var cbtDoc = await FirebaseFirestore.instance
              .collection('COUPON_BOOK_TRANSFERS')
              .doc(tId)
              .get();
          if (!cbtDoc.exists) {
            cbtDoc = await FirebaseFirestore.instance
                .collection('COUPON_BOOK_TRANSFERS')
                .doc("${tId}_0")
                .get();
          }
          if (cbtDoc.exists && mounted) {
            final data = cbtDoc.data();
            if (data != null) {
              setState(() {
                if (data['bookIds'] is List) {
                  _fetchedBooks = (data['bookIds'] as List)
                      .map((e) => e.toString().trim())
                      .where((s) => s.isNotEmpty)
                      .toList();
                }
                _fetchedStartBook = data['startBookNumber']?.toString() ??
                    data['startBook']?.toString() ??
                    data['START_BOOK']?.toString() ??
                    data['START_BOOK_NUMBER']?.toString();
                _fetchedEndBook = data['endBookNumber']?.toString() ??
                    data['endBook']?.toString() ??
                    data['END_BOOK']?.toString() ??
                    data['END_BOOK_NUMBER']?.toString();
                _fetchedSeries = data['seriesName']?.toString() ??
                    data['SERIES_NAME']?.toString() ??
                    data['serialNumber']?.toString();
              });
            }
          }
        } catch (_) {}
      }
    }
  }

  String _formatBookCode(String str) {
    String s = str.trim();
    final match = RegExp(r'^([A-Za-z]+)(\d+)$').firstMatch(s);
    if (match != null) {
      return "${match.group(1)} ${match.group(2)}";
    }
    return s;
  }

  List<String> _extractBooks(Map item) {
    List<String> books = [];
    if (item['bookIds'] is List) {
      for (var b in (item['bookIds'] as List)) {
        if (b != null && b.toString().trim().isNotEmpty) {
          books.add(_formatBookCode(b.toString()));
        }
      }
    } else if (item['bookNumbers'] is List) {
      for (var b in (item['bookNumbers'] as List)) {
        if (b != null && b.toString().trim().isNotEmpty) {
          books.add(_formatBookCode(b.toString()));
        }
      }
    } else if (item['bookIds'] is String &&
        item['bookIds'].toString().trim().isNotEmpty) {
      books.add(_formatBookCode(item['bookIds'].toString()));
    } else if (item['bookNumber'] != null &&
        item['bookNumber'].toString().trim().isNotEmpty) {
      books.add(_formatBookCode(item['bookNumber'].toString()));
    }
    return books;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    if (item is! Map) return const SizedBox.shrink();

    final String label = (item['label'] ?? '').toString();
    final String count = (item['count'] ?? '').toString();

    List<String> books = _extractBooks(item);
    if (books.isEmpty && _fetchedBooks.isNotEmpty) {
      books = _fetchedBooks;
    }

    String? startBook = item['startBookNumber']?.toString() ??
        item['startBook']?.toString() ??
        item['START_BOOK']?.toString() ??
        item['START_BOOK_NUMBER']?.toString() ??
        _fetchedStartBook;
    String? endBook = item['endBookNumber']?.toString() ??
        item['endBook']?.toString() ??
        item['END_BOOK']?.toString() ??
        item['END_BOOK_NUMBER']?.toString() ??
        _fetchedEndBook;
    String? series = item['seriesName']?.toString() ??
        item['serialNumber']?.toString() ??
        item['SERIES_NAME']?.toString() ??
        item['SERIAL_NUMBER']?.toString() ??
        _fetchedSeries;

    if (startBook != null && startBook.trim().isEmpty) startBook = null;
    if (endBook != null && endBook.trim().isEmpty) endBook = null;
    if (series != null && series.trim().isEmpty) series = null;

    // If no book list but start/end range exists, expand if range <= 500
    if (books.isEmpty && startBook != null && endBook != null) {
      int? sNum = int.tryParse(startBook.replaceAll(RegExp(r'[^0-9]'), ''));
      int? eNum = int.tryParse(endBook.replaceAll(RegExp(r'[^0-9]'), ''));
      if (sNum != null && eNum != null && eNum >= sNum && (eNum - sNum) <= 500) {
        String ser = (series ?? '').trim();
        for (int i = sNum; i <= eNum; i++) {
          books.add(ser.isNotEmpty ? "$ser $i" : "$i");
        }
      }
    }

    String? rangeStr;
    if (startBook != null && endBook != null) {
      String ser = (series ?? '').trim();
      rangeStr = ser.isNotEmpty
          ? "Book: $ser $startBook - $ser $endBook"
          : "Book: $startBook - $endBook";
    } else if (books.isNotEmpty) {
      if (books.length == 1) {
        rangeStr = "Book: ${books.first}";
      } else {
        rangeStr = "Book: ${books.first} - ${books.last}";
      }
    }

    final bool hasRange = (startBook != null && startBook.isNotEmpty) ||
        (endBook != null && endBook.isNotEmpty);
    final bool hasCouponNumbers = books.isNotEmpty || hasRange;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: hasCouponNumbers
                ? () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  }
                : null,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(
                    text: count.isNotEmpty ? '$label - $count' : label,
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                  if (rangeStr != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2.5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade100.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        rangeStr,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.purple.shade900,
                        ),
                      ),
                    ),
                  ],
                  if (hasCouponNumbers) ...[
                    const SizedBox(width: 4),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: Colors.purple.shade700,
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (hasCouponNumbers && isExpanded) ...[
            Container(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(249, 246, 255, 1.0),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                border: Border(
                  top: BorderSide(
                    color: Colors.purple.withOpacity(0.12),
                    width: 0.8,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (books.isNotEmpty) ...[
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.barcode,
                          size: 13,
                          color: Colors.purple.shade700,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          books.length == 1
                              ? "Coupon Number:"
                              : "Coupon Numbers (${books.length}):",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.purple.shade800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 6,
                      runSpacing: 5,
                      children: books.map((bNum) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: Colors.purple.shade200,
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            bNum,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.purple.shade900,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                  if (hasRange && books.isEmpty) ...[
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.number,
                          size: 13,
                          color: Colors.purple.shade700,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "Book Range:",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.purple.shade800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: Colors.purple.shade200,
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        "${series != null && series.isNotEmpty ? '$series: ' : ''}$startBook to $endBook",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.purple.shade900,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
