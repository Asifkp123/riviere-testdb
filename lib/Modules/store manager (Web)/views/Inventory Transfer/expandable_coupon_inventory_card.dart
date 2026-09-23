import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/myColors.dart';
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

  void _handleStartFieldSubmit(
      StoreManagerWebProvider provider,
      TextEditingController startController,
      int leafCount) {
    final cleaned = _cleanAndExtractBook(startController.text, leafCount);
    if (cleaned.isNotEmpty && cleaned != startController.text) {
      startController.text = cleaned;
      startController.selection =
          TextSelection.collapsed(offset: cleaned.length);
    }
    provider.updateCouponRange(widget.coupon.couponId);
    setState(() {});
    widget.endFocusNode?.requestFocus();
  }

  void _handleEndFieldSubmit(
      StoreManagerWebProvider provider,
      TextEditingController endController,
      int leafCount) {
    final cleaned = _cleanAndExtractBook(endController.text, leafCount);
    if (cleaned.isNotEmpty && cleaned != endController.text) {
      endController.text = cleaned;
      endController.selection =
          TextSelection.collapsed(offset: cleaned.length);
    }
    provider.updateCouponRange(widget.coupon.couponId);
    setState(() {});

    // Advance to next coupon card!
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

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoreManagerWebProvider>(context);

    // Ensure controllers exist
    if (!provider.couponQuantityControllers
        .containsKey(widget.coupon.couponId)) {
      provider.couponQuantityControllers[widget.coupon.couponId] =
          TextEditingController();
    }
    if (!provider.couponStartBookControllers
        .containsKey(widget.coupon.couponId)) {
      provider.couponStartBookControllers[widget.coupon.couponId] =
          TextEditingController();
    }
    if (!provider.couponEndBookControllers
        .containsKey(widget.coupon.couponId)) {
      provider.couponEndBookControllers[widget.coupon.couponId] =
          TextEditingController();
    }

    final qtyController =
        provider.couponQuantityControllers[widget.coupon.couponId]!;
    final startController =
        provider.couponStartBookControllers[widget.coupon.couponId]!;
    final endController =
        provider.couponEndBookControllers[widget.coupon.couponId]!;

    final startText = startController.text.trim();
    final endText = endController.text.trim();
    final int? startNum = int.tryParse(startText);
    final int? endNum = int.tryParse(endText);

    final String series = widget.coupon.serialNumber.isNotEmpty
        ? widget.coupon.serialNumber.toUpperCase()
        : 'AA';
    final int leafCount =
        widget.coupon.leafCount > 0 ? widget.coupon.leafCount : 11;

    final bool hasRange = startNum != null && endNum != null;
    final bool isValidRange = hasRange && endNum >= startNum;
    final bool isInvalidRange = hasRange && endNum < startNum;

    int totalBooks = 0;
    if (isValidRange) {
      totalBooks = (endNum - startNum) + 1;
    }

    final isExpanded = _localExpanded ||
        (provider.couponExpandedState[widget.coupon.couponId] ??
            provider.expandAllCoupons);

    // Wire up hardware keyboard Tab key handling for USB scanners & web browsers
    widget.startFocusNode?.onKeyEvent = (node, event) {
      if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.tab) {
        if (!HardwareKeyboard.instance.isShiftPressed) {
          _handleStartFieldSubmit(provider, startController, leafCount);
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    };

    widget.endFocusNode?.onKeyEvent = (node, event) {
      if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.tab) {
        if (!HardwareKeyboard.instance.isShiftPressed) {
          _handleEndFieldSubmit(provider, endController, leafCount);
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    };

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
                      if (isValidRange && !isExpanded) ...[
                        const SizedBox(height: 3),
                        Text(
                          'Books $startNum - $endNum ($totalBooks Books)',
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
                      if (hasRange)
                        InkWell(
                          onTap: () {
                            startController.clear();
                            endController.clear();
                            qtyController.clear();
                            provider.updateCouponRange(widget.coupon.couponId);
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

                  // Inputs Row: Start Book and End Book
                  Row(
                    children: [
                      // Start Book Input
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Start Book #',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              height: 38,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: (widget.startFocusNode?.hasFocus ?? false)
                                      ? blue3F9D
                                      : Colors.grey.shade300,
                                  width: (widget.startFocusNode?.hasFocus ?? false)
                                      ? 1.5
                                      : 1.0,
                                ),
                              ),
                              child: TextField(
                                controller: startController,
                                focusNode: widget.startFocusNode,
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
                                  _handleStartFieldSubmit(
                                      provider, startController, leafCount);
                                },
                                decoration: const InputDecoration(
                                  hintText: 'e.g. 100 or scan',
                                  hintStyle: TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                        child: Icon(Icons.arrow_forward_rounded,
                            size: 18, color: Colors.grey),
                      ),
                      // End Book Input
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'End Book #',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              height: 38,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: (widget.endFocusNode?.hasFocus ?? false)
                                      ? blue3F9D
                                      : Colors.grey.shade300,
                                  width: (widget.endFocusNode?.hasFocus ?? false)
                                      ? 1.5
                                      : 1.0,
                                ),
                              ),
                              child: TextField(
                                controller: endController,
                                focusNode: widget.endFocusNode,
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
                                  _handleEndFieldSubmit(
                                      provider, endController, leafCount);
                                },
                                decoration: const InputDecoration(
                                  hintText: 'e.g. 500 or scan',
                                  hintStyle: TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Dynamic Live Range Calculation Card
                  if (isValidRange)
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
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Serial Range: $series$startNum  ➔  $series$endNum',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.green.shade900,
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (isInvalidRange)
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
