import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/myColors.dart';
import '../../../Common/web_coupon_camera_scanner_dialog.dart';
import '../../../SalesManager/modalClass/coupenModel.dart';
import '../../Controllers/store_manager_web_controller.dart';

class ExpandableCouponInventoryCard extends StatefulWidget {
  final CouponModel coupon;
  final int focusIndex;
  final FocusNode? startFocusNode;
  final FocusNode? endFocusNode;
  final FocusNode? nextFocusNode;
  final String? nextCouponId;
  final VoidCallback? onAdvanceToNext;

  const ExpandableCouponInventoryCard({
    super.key,
    required this.coupon,
    required this.focusIndex,
    this.startFocusNode,
    this.endFocusNode,
    this.nextFocusNode,
    this.nextCouponId,
    this.onAdvanceToNext,
  });

  @override
  State<ExpandableCouponInventoryCard> createState() =>
      _ExpandableCouponInventoryCardState();
}

class _ExpandableCouponInventoryCardState
    extends State<ExpandableCouponInventoryCard> {
  bool _localExpanded = false;

  @override
  void initState() {
    super.initState();
    _attachFocusListeners();
  }

  @override
  void didUpdateWidget(covariant ExpandableCouponInventoryCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.startFocusNode != widget.startFocusNode ||
        oldWidget.endFocusNode != widget.endFocusNode) {
      _detachFocusListeners(oldWidget);
      _attachFocusListeners();
    }
  }

  @override
  void dispose() {
    _detachFocusListeners(widget);
    super.dispose();
  }

  void _attachFocusListeners() {
    widget.startFocusNode?.addListener(_onFocusChange);
    widget.endFocusNode?.addListener(_onFocusChange);
  }

  void _detachFocusListeners(ExpandableCouponInventoryCard card) {
    card.startFocusNode?.removeListener(_onFocusChange);
    card.endFocusNode?.removeListener(_onFocusChange);
  }

  void _onFocusChange() {
    if ((widget.startFocusNode?.hasFocus ?? false) ||
        (widget.endFocusNode?.hasFocus ?? false)) {
      if (!_localExpanded) {
        setState(() {
          _localExpanded = true;
        });
      }
    }
  }

  /// Clean raw scanned string or keyboard input into a sanitized Book Number
  String _cleanAndExtractBook(String raw, int leafCount) {
    final clean = raw.trim().toUpperCase();
    if (clean.isEmpty) return '';

    // 1. Pure numeric (e.g. 100, 500)
    if (RegExp(r'^\d+$').hasMatch(clean)) {
      final numVal = int.tryParse(clean);
      if (numVal != null && clean.length >= 6 && leafCount > 0) {
        // High leaf barcode: calculate book number
        final estimatedBook = ((numVal - 1) ~/ leafCount) + 1;
        return estimatedBook.toString();
      }
      return clean;
    }

    // 2. Series prefix + digits (e.g. XX100, XX 100, AA-100, N/50)
    final match = RegExp(r'^[A-Z\-_/\s]*(\d+)$').firstMatch(clean);
    if (match != null) {
      final numStr = match.group(1)!;
      final numVal = int.tryParse(numStr);
      if (numVal != null) {
        if (numStr.length >= 6 && leafCount > 0) {
          final estimatedBook = ((numVal - 1) ~/ leafCount) + 1;
          return estimatedBook.toString();
        }
        return numVal.toString();
      }
    }

    // 3. Fallback: extract all digits
    final digits = clean.replaceAll(RegExp(r'[^0-9]'), '');
    return digits;
  }

  /// Start Book #: Tab / Enter advances to End Book # (next textformfield)
  void _handleRangeStartSubmit(
      StoreManagerWebProvider provider,
      CouponBookRange range,
      int leafCount) {
    final cleaned = _cleanAndExtractBook(range.startController.text, leafCount);
    if (cleaned.isNotEmpty && cleaned != range.startController.text) {
      range.startController.text = cleaned;
      range.startController.selection =
          TextSelection.collapsed(offset: cleaned.length);
    }
    provider.updateCouponRange(widget.coupon.couponId);
    setState(() {});
    range.endFocusNode.requestFocus();
  }

  /// End Book #: Tab key advances to next textformfield
  void _handleRangeEndTab(
      StoreManagerWebProvider provider,
      CouponBookRange range,
      int index,
      List<CouponBookRange> ranges,
      int leafCount) {
    final cleaned = _cleanAndExtractBook(range.endController.text, leafCount);
    if (cleaned.isNotEmpty && cleaned != range.endController.text) {
      range.endController.text = cleaned;
      range.endController.selection =
          TextSelection.collapsed(offset: cleaned.length);
    }
    provider.updateCouponRange(widget.coupon.couponId);
    setState(() {});

    if (index + 1 < ranges.length) {
      // Focus existing next range row's Start Book #
      ranges[index + 1].startFocusNode.requestFocus();
    } else {
      // Last range row in this coupon! Advance to next coupon card's first textformfield
      if (widget.onAdvanceToNext != null) {
        widget.onAdvanceToNext!();
      } else if (widget.nextFocusNode != null) {
        if (widget.nextCouponId != null) {
          provider.setCouponExpanded(widget.nextCouponId!, true);
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          widget.nextFocusNode!.requestFocus();
        });
      }
    }
  }

  /// End Book #: Enter key works as "+" button to add next book range
  void _handleAddNextBookEnter(
      StoreManagerWebProvider provider,
      CouponBookRange range,
      int leafCount) {
    final cleaned = _cleanAndExtractBook(range.endController.text, leafCount);
    if (cleaned.isNotEmpty && cleaned != range.endController.text) {
      range.endController.text = cleaned;
      range.endController.selection =
          TextSelection.collapsed(offset: cleaned.length);
    }
    provider.updateCouponRange(widget.coupon.couponId);
    setState(() {});

    // Working as "+" button: add a new book range row and immediately focus its Start Book #!
    provider.addCouponRangeRow(widget.coupon.couponId);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final updatedRanges =
          provider.getCouponRanges(widget.coupon.couponId);
      updatedRanges.last.startFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoreManagerWebProvider>(context);

    // Ensure controllers exist
    if (!provider.couponQuantityControllers
        .containsKey(widget.coupon.couponId)) {
      provider.couponQuantityControllers[widget.coupon.couponId] =
          TextEditingController();
    }

    final qtyController =
        provider.couponQuantityControllers[widget.coupon.couponId]!;
    final ranges = provider.getCouponRanges(widget.coupon.couponId);

    final String series = widget.coupon.serialNumber.isNotEmpty
        ? widget.coupon.serialNumber.toUpperCase()
        : 'AA';
    final int leafCount =
        widget.coupon.leafCount > 0 ? widget.coupon.leafCount : 11;

    // Calculate totals across all ranges
    int totalBooks = 0;
    List<Map<String, int>> validRanges = [];
    bool hasAnyInvalid = false;
    bool hasAnyRangeEntered = false;

    for (var r in ranges) {
      final s = int.tryParse(r.startController.text.trim());
      final e = int.tryParse(r.endController.text.trim());
      if (s != null || e != null) hasAnyRangeEntered = true;
      if (s != null && e != null) {
        if (e >= s) {
          final count = (e - s) + 1;
          totalBooks += count;
          validRanges.add({'start': s, 'end': e, 'count': count});
        } else {
          hasAnyInvalid = true;
        }
      }
    }

    final isExpanded = _localExpanded ||
        (provider.couponExpandedState[widget.coupon.couponId] ??
            provider.expandAllCoupons);

    // Wire up hardware keyboard: Tab = next textformfield, Enter = "+" button for next book
    for (int i = 0; i < ranges.length; i++) {
      final range = ranges[i];

      // Start Book # key events
      range.startFocusNode.onKeyEvent = (node, event) {
        if (event is KeyDownEvent) {
          // Tab key: next textformfield (End Book #)
          if (event.logicalKey == LogicalKeyboardKey.tab &&
              !HardwareKeyboard.instance.isShiftPressed) {
            _handleRangeStartSubmit(provider, range, leafCount);
            return KeyEventResult.handled;
          }
          // Enter key in Start Book #: advances to End Book #
          if (event.logicalKey == LogicalKeyboardKey.enter ||
              event.logicalKey == LogicalKeyboardKey.numpadEnter) {
            _handleRangeStartSubmit(provider, range, leafCount);
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      };

      // End Book # key events
      range.endFocusNode.onKeyEvent = (node, event) {
        if (event is KeyDownEvent) {
          // Tab key: next textformfield
          if (event.logicalKey == LogicalKeyboardKey.tab &&
              !HardwareKeyboard.instance.isShiftPressed) {
            _handleRangeEndTab(provider, range, i, ranges, leafCount);
            return KeyEventResult.handled;
          }
          // Enter key: working as "+" button to add next book range!
          if (event.logicalKey == LogicalKeyboardKey.enter ||
              event.logicalKey == LogicalKeyboardKey.numpadEnter) {
            _handleAddNextBookEnter(provider, range, leafCount);
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      };
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isExpanded ? blue3F9D : blue8ED0,
          width: isExpanded ? 1.5 : 1.0,
        ),
        boxShadow: isExpanded
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                )
              ]
            : null,
      ),
      child: Column(
        children: [
          // Header Row (Standard Product Line Layout)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                // Icon Avatar
                CircleAvatar(
                  backgroundColor: greenFFBA,
                  radius: 15,
                  child: const Icon(
                    Icons.arrow_downward_sharp,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),

                // Coupon Name and Badges
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.coupon.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Series Pill Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                  color: Colors.blue.shade200, width: 0.8),
                            ),
                            child: Text(
                              'Series: $series',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (validRanges.isNotEmpty && !isExpanded) ...[
                        const SizedBox(height: 3),
                        Text(
                          'Books: ${validRanges.map((r) => "${r['start']}-${r['end']}").join(", ")} ($totalBooks Books)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Quantity Box (Auto-filled or manual)
                Container(
                  margin:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteF7F7,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 65,
                      minHeight: 30,
                      maxHeight: 34,
                    ),
                    child: TextField(
                      controller: qtyController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Qty',
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 7),
                      ),
                    ),
                  ),
                ),

                /*
                const SizedBox(width: 4),

                // Expand / Collapse Serialized Range Toggle Button
                InkWell(
                  onTap: () {
                    final nextState = !isExpanded;
                    setState(() {
                      _localExpanded = nextState;
                    });
                    provider.setCouponExpanded(
                        widget.coupon.couponId, nextState);
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: isExpanded
                          ? blue3F9D.withOpacity(0.12)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isExpanded ? blue3F9D : Colors.grey.shade300,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          size: 16,
                          color: isExpanded ? blue3F9D : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isExpanded ? 'Hide Range' : 'Book Range',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color:
                                isExpanded ? blue3F9D : Colors.grey.shade800,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: 16,
                          color: isExpanded ? blue3F9D : Colors.grey.shade700,
                        ),
                      ],
                    ),
                  ),
                ),
                */
              ],
            ),
          ),

          // Expandable Serialized Range Entry Panel
          if (isExpanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF6F9FD),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(9),
                  bottomRight: Radius.circular(9),
                ),
                border: Border(
                  top: BorderSide(color: Colors.blue.shade100, width: 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.format_list_numbered_rounded,
                          size: 16, color: blue3F9D),
                      const SizedBox(width: 6),
                      Text(
                        'Serialized Inward Range (Books)',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: blue3F9D,
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () async {
                          final startScanned =
                              await WebCouponCameraScannerDialog.scanSingle(
                            context,
                            title: '1. Scan START Book (${widget.coupon.name})',
                            subtitle:
                                'Align start coupon book cover or leaf in camera',
                            leafCount: leafCount,
                            keepSeries: false,
                          );
                          if (startScanned == null ||
                              startScanned.isEmpty ||
                              !context.mounted) return;

                          final currentRanges =
                              provider.getCouponRanges(widget.coupon.couponId);
                          final targetRange = currentRanges.last;
                          targetRange.startController.text = startScanned;
                          provider.updateCouponRange(widget.coupon.couponId);
                          setState(() {});

                          if (!context.mounted) return;
                          final endScanned =
                              await WebCouponCameraScannerDialog.scanSingle(
                            context,
                            title: '2. Scan END Book (${widget.coupon.name})',
                            subtitle:
                                'Align end coupon book cover or leaf in camera',
                            leafCount: leafCount,
                            keepSeries: false,
                          );
                          if (endScanned != null &&
                              endScanned.isNotEmpty &&
                              context.mounted) {
                            targetRange.endController.text = endScanned;
                            provider.updateCouponRange(widget.coupon.couponId);
                            setState(() {});
                          }
                        },
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: blue3F9D.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                                color: blue3F9D.withValues(alpha: 0.3)),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.camera_alt_outlined,
                                  size: 13, color: blue3F9D),
                              SizedBox(width: 4),
                              Text(
                                'Scan Camera',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: blue3F9D,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (hasAnyRangeEntered)
                        InkWell(
                          onTap: () {
                            provider.clearCouponRanges(widget.coupon.couponId);
                            setState(() {});
                          },
                          child: Text(
                            'Clear Range',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red.shade600,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Inputs Rows: Multi-range support with + button
                  Column(
                    children: List.generate(ranges.length, (i) {
                      final range = ranges[i];
                      final isLastRow = (i == ranges.length - 1);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Start Book Input
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (i == 0) ...[
                                    const Text(
                                      'Start Book #',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: grey5454,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                  Container(
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: range.startFocusNode.hasFocus
                                            ? blue3F9D
                                            : Colors.grey.shade300,
                                        width: range.startFocusNode.hasFocus
                                            ? 1.5
                                            : 1.0,
                                      ),
                                    ),
                                    child: TextField(
                                      controller: range.startController,
                                      focusNode: range.startFocusNode,
                                      textInputAction: TextInputAction.next,
                                      keyboardType: TextInputType.text,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'[a-zA-Z0-9\-_/\s]')),
                                      ],
                                      onChanged: (val) {
                                        provider.updateCouponRange(
                                            widget.coupon.couponId);
                                        setState(() {});
                                      },
                                      onSubmitted: (_) {
                                        // Tab / Enter moves to End Book # (next textformfield)
                                        _handleRangeStartSubmit(
                                            provider, range, leafCount);
                                      },
                                      decoration: InputDecoration(
                                        hintText: i == 0
                                            ? 'e.g. 12 or scan'
                                            : 'Start book',
                                        hintStyle: const TextStyle(
                                            fontSize: 12, color: Colors.grey),
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 10),
                                        suffixIcon: IconButton(
                                          icon: const Icon(
                                              Icons.camera_alt_outlined,
                                              size: 16,
                                              color: blue3F9D),
                                          tooltip:
                                              'Scan Start Book with Camera',
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: () async {
                                            final scanned =
                                                await WebCouponCameraScannerDialog
                                                    .scanSingle(
                                              context,
                                              title:
                                                  'Scan Start Book (${widget.coupon.name})',
                                              subtitle:
                                                  'Align start coupon book cover or leaf in camera',
                                              leafCount: leafCount,
                                              keepSeries: false,
                                            );
                                            if (scanned != null &&
                                                scanned.isNotEmpty &&
                                                context.mounted) {
                                              range.startController.text =
                                                  scanned;
                                              _handleRangeStartSubmit(
                                                  provider, range, leafCount);
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 8,
                                right: 8,
                                bottom: 10,
                                top: i == 0 ? 18 : 0,
                              ),
                              child: const Icon(Icons.arrow_forward_rounded,
                                  size: 18, color: Colors.grey),
                            ),
                            // End Book Input
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (i == 0) ...[
                                    const Text(
                                      'End Book #',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: grey5454,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                  Container(
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: range.endFocusNode.hasFocus
                                            ? blue3F9D
                                            : Colors.grey.shade300,
                                        width: range.endFocusNode.hasFocus
                                            ? 1.5
                                            : 1.0,
                                      ),
                                    ),
                                    child: TextField(
                                      controller: range.endController,
                                      focusNode: range.endFocusNode,
                                      textInputAction: TextInputAction.next,
                                      keyboardType: TextInputType.text,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'[a-zA-Z0-9\-_/\s]')),
                                      ],
                                      onChanged: (val) {
                                        provider.updateCouponRange(
                                            widget.coupon.couponId);
                                        setState(() {});
                                      },
                                      onSubmitted: (_) {
                                        // Enter key works as "+" button for next book!
                                        _handleAddNextBookEnter(
                                            provider, range, leafCount);
                                      },
                                      decoration: InputDecoration(
                                        hintText: i == 0
                                            ? 'e.g. 333 or scan'
                                            : 'End book',
                                        hintStyle: const TextStyle(
                                            fontSize: 12, color: Colors.grey),
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 10),
                                        suffixIcon: IconButton(
                                          icon: const Icon(
                                              Icons.camera_alt_outlined,
                                              size: 16,
                                              color: blue3F9D),
                                          tooltip: 'Scan End Book with Camera',
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: () async {
                                            final scanned =
                                                await WebCouponCameraScannerDialog
                                                    .scanSingle(
                                              context,
                                              title:
                                                  'Scan End Book (${widget.coupon.name})',
                                              subtitle:
                                                  'Align end coupon book cover or leaf in camera',
                                              leafCount: leafCount,
                                              keepSeries: false,
                                            );
                                            if (scanned != null &&
                                                scanned.isNotEmpty &&
                                                context.mounted) {
                                              range.endController.text =
                                                  scanned;
                                              provider.updateCouponRange(
                                                  widget.coupon.couponId);
                                              setState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),

                            // Action buttons: Plus button & Delete button
                            Padding(
                              padding: EdgeInsets.only(top: i == 0 ? 18 : 0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Plus Button (always shown on the last row)
                                  if (isLastRow)
                                    Tooltip(
                                      message: 'Add next book range (Enter)',
                                      child: InkWell(
                                        onTap: () {
                                          provider.addCouponRangeRow(
                                              widget.coupon.couponId);
                                          WidgetsBinding.instance
                                              .addPostFrameCallback((_) {
                                            final updated = provider
                                                .getCouponRanges(
                                                    widget.coupon.couponId);
                                            updated.last.startFocusNode
                                                .requestFocus();
                                          });
                                        },
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Container(
                                          height: 38,
                                          width: 38,
                                          decoration: BoxDecoration(
                                            color: blue3F9D,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                    blue3F9D.withOpacity(0.3),
                                                blurRadius: 4,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 22,
                                          ),
                                        ),
                                      ),
                                    ),

                                  // Delete Button (if more than 1 range row)
                                  if (ranges.length > 1) ...[
                                    if (isLastRow) const SizedBox(width: 6),
                                    Tooltip(
                                      message: 'Remove this range',
                                      child: InkWell(
                                        onTap: () {
                                          provider.removeCouponRangeRow(
                                              widget.coupon.couponId, i);
                                        },
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Container(
                                          height: 38,
                                          width: 38,
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade50,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: Colors.red.shade200),
                                          ),
                                          child: Icon(
                                            Icons.delete_outline_rounded,
                                            color: Colors.red.shade600,
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 6),

                  // Dynamic Live Range Calculation Card
                  if (validRanges.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  size: 16, color: Colors.green.shade700),
                              const SizedBox(width: 6),
                              Text(
                                'Total: $totalBooks Books',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade800,
                                ),
                              ),
                              if (validRanges.length > 1) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '(${validRanges.length} ranges)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.green.shade700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Serial Range: ' +
                                validRanges
                                    .map((r) =>
                                        '$series${r['start']} ➔ $series${r['end']}')
                                    .join('  |  '),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (hasAnyInvalid)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline_rounded,
                              size: 16, color: Colors.red),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'End Book # cannot be less than Start Book #',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline,
                              size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Entering Start and End Book numbers will auto-calculate quantity and register serialized inventory.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
