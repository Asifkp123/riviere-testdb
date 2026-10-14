import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../Common/web_coupon_camera_scanner_dialog.dart';

enum ScanTarget { startCoupon, endCoupon }

class BarcodeScannerTestPage extends StatefulWidget {
  const BarcodeScannerTestPage({super.key});

  @override
  State<BarcodeScannerTestPage> createState() => _BarcodeScannerTestPageState();
}

class _BarcodeScannerTestPageState extends State<BarcodeScannerTestPage> {
  // Input Controllers & Focus Nodes
  final TextEditingController _startCouponController = TextEditingController();
  final TextEditingController _endCouponController = TextEditingController();

  final FocusNode _startFocusNode = FocusNode();
  final FocusNode _endFocusNode = FocusNode();

  // Active target for Global Hands-free mode
  ScanTarget _activeTarget = ScanTarget.startCoupon;

  // Global key buffering
  final StringBuffer _keystrokeBuffer = StringBuffer();
  DateTime? _firstKeyPressTime;
  DateTime? _lastKeypressTime;
  Timer? _bufferDebounceTimer;

  // Parsed Inventory Data
  String? _startSeries;
  int? _startBook;
  int? _startLeaf;
  String _startRaw = '';

  String? _endSeries;
  int? _endBook;
  int? _endLeaf;
  String _endRaw = '';

  // Visual pulse indicators
  bool _flashStartSuccess = false;
  bool _flashEndSuccess = false;

  @override
  void initState() {
    super.initState();
    // Register global hardware keyboard handler for USB barcode scanner
    HardwareKeyboard.instance.addHandler(_handleGlobalKeyEvent);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleGlobalKeyEvent);
    _bufferDebounceTimer?.cancel();
    _startCouponController.dispose();
    _endCouponController.dispose();
    _startFocusNode.dispose();
    _endFocusNode.dispose();
    super.dispose();
  }

  /// Global Hardware Keyboard Wedge interceptor (USB Barcode Scanner)
  bool _handleGlobalKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return false;

    // If user is currently typing in a focused TextField, let Flutter handle it naturally
    if (_startFocusNode.hasFocus || _endFocusNode.hasFocus) {
      return false;
    }

    final now = DateTime.now();

    // Terminator key: Enter or Tab from USB scanner when not focused
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter ||
        event.logicalKey == LogicalKeyboardKey.tab) {
      if (_keystrokeBuffer.isNotEmpty) {
        final scannedData = _keystrokeBuffer.toString().trim();
        _processScannedBarcode(scannedData, sourceTarget: _activeTarget);

        _keystrokeBuffer.clear();
        _firstKeyPressTime = null;
        _lastKeypressTime = null;
        _bufferDebounceTimer?.cancel();
        return true;
      }
      return false;
    }

    // Capture printable characters
    final char = event.character;
    if (char != null && char.isNotEmpty && char.codeUnitAt(0) >= 32) {
      if (_lastKeypressTime != null &&
          now.difference(_lastKeypressTime!).inMilliseconds > 300) {
        _keystrokeBuffer.clear();
        _firstKeyPressTime = now;
      } else {
        _firstKeyPressTime ??= now;
      }

      _lastKeypressTime = now;
      _keystrokeBuffer.write(char);

      // Debounce timer for scanner in hands-free mode
      _bufferDebounceTimer?.cancel();
      _bufferDebounceTimer = Timer(const Duration(milliseconds: 250), () {
        if (_keystrokeBuffer.isNotEmpty) {
          final data = _keystrokeBuffer.toString().trim();
          if (data.isNotEmpty) {
            _processScannedBarcode(data, sourceTarget: _activeTarget);
          }
          _keystrokeBuffer.clear();
          _firstKeyPressTime = null;
          _lastKeypressTime = null;
        }
      });

      return true;
    }

    return false;
  }

  /// Live parsing as user types any length value into TextField
  void _onInputChanged(String raw, {required ScanTarget target}) {
    final clean = raw.trim();
    final parsed = _parseBarcode(clean);
    setState(() {
      if (target == ScanTarget.startCoupon) {
        _startRaw = clean;
        _startSeries = parsed['series'];
        _startBook = parsed['bookNumber'];
        _startLeaf = parsed['leafNumber'];
      } else {
        _endRaw = clean;
        _endSeries = parsed['series'];
        _endBook = parsed['bookNumber'];
        _endLeaf = parsed['leafNumber'];
      }
    });
  }

  /// Parse raw scanned string into Series, Book Number, and/or Leaf Number
  Map<String, dynamic> _parseBarcode(String raw) {
    final clean = raw.trim().toUpperCase();

    // Pattern 1: Series Letters + Digits (e.g. AA100, N50, XX100, AA379523)
    final alphaNumericMatch = RegExp(r'^([A-Z]+)\s*(\d+)$').firstMatch(clean);
    if (alphaNumericMatch != null) {
      final series = alphaNumericMatch.group(1)!;
      final numberStr = alphaNumericMatch.group(2)!;
      final number = int.tryParse(numberStr);

      if (number != null && numberStr.length >= 5) {
        final estimatedBook = ((number - 1) ~/ 11) + 1;
        return {
          'series': series,
          'bookNumber': estimatedBook,
          'leafNumber': number,
        };
      } else {
        return {
          'series': series,
          'bookNumber': number,
          'leafNumber': null,
        };
      }
    }

    // Pattern 2: Pure Numeric (e.g. 100, 250)
    final numericMatch = RegExp(r'^\d+$').firstMatch(clean);
    if (numericMatch != null) {
      final numVal = int.tryParse(clean);
      return {
        'series': '',
        'bookNumber': numVal,
        'leafNumber': null,
      };
    }

    // Pattern 3: Separated by dash/slash (e.g. AA-100, N/50)
    final separatedMatch = RegExp(r'^([A-Z]+)[-_/](\d+)$').firstMatch(clean);
    if (separatedMatch != null) {
      final series = separatedMatch.group(1)!;
      final numVal = int.tryParse(separatedMatch.group(2)!);
      return {
        'series': series,
        'bookNumber': numVal,
        'leafNumber': null,
      };
    }

    return {
      'series': '',
      'bookNumber': null,
      'leafNumber': null,
    };
  }

  /// Process completed barcode scan
  void _processScannedBarcode(String raw, {required ScanTarget sourceTarget}) {
    if (raw.isEmpty) return;

    final parsed = _parseBarcode(raw);

    setState(() {
      if (sourceTarget == ScanTarget.startCoupon) {
        _startRaw = raw;
        _startSeries = parsed['series'];
        _startBook = parsed['bookNumber'];
        _startLeaf = parsed['leafNumber'];
        _startCouponController.text = raw;

        _flashStartSuccess = true;
        // Auto advance target to End Coupon!
        _activeTarget = ScanTarget.endCoupon;
        _endFocusNode.requestFocus();
      } else if (sourceTarget == ScanTarget.endCoupon) {
        _endRaw = raw;
        _endSeries = parsed['series'];
        _endBook = parsed['bookNumber'];
        _endLeaf = parsed['leafNumber'];
        _endCouponController.text = raw;

        _flashEndSuccess = true;
      }
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          _flashStartSuccess = false;
          _flashEndSuccess = false;
        });
      }
    });
  }

  void _resetInventoryTest() {
    setState(() {
      _startCouponController.clear();
      _endCouponController.clear();
      _startRaw = '';
      _startSeries = null;
      _startBook = null;
      _startLeaf = null;

      _endRaw = '';
      _endSeries = null;
      _endBook = null;
      _endLeaf = null;

      _activeTarget = ScanTarget.startCoupon;
    });
    _startFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasBoth = _startBook != null && _endBook != null;
    final int totalBooks = hasBoth && _endBook! >= _startBook!
        ? (_endBook! - _startBook!) + 1
        : 0;
    final bool isRangeValid = hasBoth && _endBook! >= _startBook!;
    final bool isSeriesMismatch = hasBoth &&
        _startSeries != null &&
        _endSeries != null &&
        _startSeries!.isNotEmpty &&
        _endSeries!.isNotEmpty &&
        _startSeries != _endSeries;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Inventory In: Coupon Scanner Test',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 950),
            child: _buildScannerCard(
              hasBoth: hasBoth,
              totalBooks: totalBooks,
              isRangeValid: isRangeValid,
              isSeriesMismatch: isSeriesMismatch,
            ),
          ),
        ),
      ),
    );
  }

  /// Main Scanner Card (The exact requested section)
  Widget _buildScannerCard({
    required bool hasBoth,
    required int totalBooks,
    required bool isRangeValid,
    required bool isSeriesMismatch,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.inventory_2_rounded,
                        color: Colors.blue.shade700, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Inventory In: Start & End Coupon Scanner Test',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: _resetInventoryTest,
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Reset / Scan Next Batch'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                  side: BorderSide(color: Colors.red.shade200),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  textStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Simulates scanning the first coupon book cover/leaf and the last coupon book cover/leaf in a carton.',
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),

          // Two Target Cards: Start Coupon & End Coupon
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // START COUPON CARD
              Expanded(
                child: _buildCouponCard(
                  target: ScanTarget.startCoupon,
                  title: '1. Scan START Coupon',
                  controller: _startCouponController,
                  focusNode: _startFocusNode,
                  isTargetActive: _activeTarget == ScanTarget.startCoupon,
                  isFlashing: _flashStartSuccess,
                  rawText: _startRaw,
                  series: _startSeries,
                  bookNum: _startBook,
                  leafNum: _startLeaf,
                  onSelectTarget: () {
                    setState(() {
                      _activeTarget = ScanTarget.startCoupon;
                    });
                    _startFocusNode.requestFocus();
                  },
                  onManualSubmitted: (val) {
                    _processScannedBarcode(val, sourceTarget: ScanTarget.startCoupon);
                  },
                ),
              ),
              const SizedBox(width: 18),

              // END COUPON CARD
              Expanded(
                child: _buildCouponCard(
                  target: ScanTarget.endCoupon,
                  title: '2. Scan END Coupon',
                  controller: _endCouponController,
                  focusNode: _endFocusNode,
                  isTargetActive: _activeTarget == ScanTarget.endCoupon,
                  isFlashing: _flashEndSuccess,
                  rawText: _endRaw,
                  series: _endSeries,
                  bookNum: _endBook,
                  leafNum: _endLeaf,
                  onSelectTarget: () {
                    setState(() {
                      _activeTarget = ScanTarget.endCoupon;
                    });
                    _endFocusNode.requestFocus();
                  },
                  onManualSubmitted: (val) {
                    _processScannedBarcode(val, sourceTarget: ScanTarget.endCoupon);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Result Summary Card
          _buildRangeResultCard(
            hasBoth: hasBoth,
            totalBooks: totalBooks,
            isRangeValid: isRangeValid,
            isSeriesMismatch: isSeriesMismatch,
          ),
        ],
      ),
    );
  }

  /// Coupon Card
  Widget _buildCouponCard({
    required ScanTarget target,
    required String title,
    required TextEditingController controller,
    required FocusNode focusNode,
    required bool isTargetActive,
    required bool isFlashing,
    required String rawText,
    required String? series,
    required int? bookNum,
    required int? leafNum,
    required VoidCallback onSelectTarget,
    required ValueChanged<String> onManualSubmitted,
  }) {
    final isScanned = rawText.isNotEmpty;
    final borderColor = isFlashing
        ? Colors.green
        : isTargetActive
            ? Colors.purple.shade600
            : isScanned
                ? Colors.green.shade300
                : Colors.grey.shade300;

    final bgColor = isFlashing
        ? Colors.green.shade50
        : isTargetActive
            ? Colors.purple.shade50.withOpacity(0.35)
            : isScanned
                ? Colors.green.shade50.withOpacity(0.2)
                : const Color(0xFFFAFAFA);

    return InkWell(
      onTap: onSelectTarget,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: isTargetActive ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isTargetActive ? Colors.purple.shade900 : Colors.black87,
                  ),
                ),
                if (isTargetActive)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.purple.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Ready for Scan',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.purple.shade800,
                      ),
                    ),
                  )
                else if (isScanned)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check, size: 12, color: Colors.green),
                        const SizedBox(width: 4),
                        Text(
                          'Captured',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade800,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Barcode Input Box
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: (val) {
                  _onInputChanged(val, target: target);
                },
                onSubmitted: onManualSubmitted,
                decoration: InputDecoration(
                  hintText: 'Point scanner & scan...',
                  hintStyle: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade400),
                  prefixIcon: const Icon(Icons.barcode_reader, size: 20, color: Colors.grey),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.camera_alt_outlined, size: 18, color: Colors.purple),
                        tooltip: 'Scan with Camera',
                        onPressed: () async {
                          final scanned = await WebCouponCameraScannerDialog.scanSingle(
                            context,
                            title: target == ScanTarget.startCoupon
                                ? 'Test Camera Scan: START Coupon'
                                : 'Test Camera Scan: END Coupon',
                            subtitle: 'Align coupon barcode within camera viewfinder',
                            leafCount: 11,
                            keepSeries: true,
                          );
                          if (scanned != null && scanned.isNotEmpty) {
                            controller.text = scanned;
                            _processScannedBarcode(scanned, sourceTarget: target);
                          }
                        },
                      ),
                      if (controller.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 16),
                          onPressed: () {
                            controller.clear();
                            _onInputChanged('', target: target);
                            onSelectTarget();
                          },
                        ),
                    ],
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Information Box
            if (isScanned) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _buildInfoRow('Raw String', rawText, isBold: true),
                    const Divider(height: 12),
                    _buildInfoRow('Series Name', series?.isNotEmpty == true ? series! : 'N/A'),
                    const Divider(height: 12),
                    _buildInfoRow('Book Number', bookNum != null ? '#$bookNum' : 'N/A',
                        valueColor: Colors.purple.shade700),
                    if (leafNum != null) ...[
                      const Divider(height: 12),
                      _buildInfoRow('Leaf Number', '#$leafNum', valueColor: Colors.blue.shade700),
                    ],
                  ],
                ),
              ),
            ] else ...[
              Container(
                constraints: const BoxConstraints(minHeight: 70),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Waiting for scanner barcode input...',
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade400),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Range Calculation Result Card
  Widget _buildRangeResultCard({
    required bool hasBoth,
    required int totalBooks,
    required bool isRangeValid,
    required bool isSeriesMismatch,
  }) {
    if (!hasBoth) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(Icons.pending_actions_rounded, color: Colors.grey.shade400, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Scan both Start Coupon and End Coupon to verify the batch range and calculate total books.',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
              ),
            ),
          ],
        ),
      );
    }

    final Color statusColor = isRangeValid && !isSeriesMismatch
        ? Colors.green
        : Colors.red;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    isRangeValid && !isSeriesMismatch
                        ? Icons.check_circle_rounded
                        : Icons.error_outline_rounded,
                    color: statusColor,
                    size: 24,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isRangeValid && !isSeriesMismatch
                        ? 'Valid Coupon Batch Range Scanned!'
                        : 'Invalid Range or Series Mismatch',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: isRangeValid ? Colors.green : Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$totalBooks Books Calculated',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Visual Range Display
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('Start Book', style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      '${_startSeries ?? ''} $_startBook',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ],
                ),
                Icon(Icons.arrow_forward_rounded, color: Colors.purple.shade600, size: 24),
                Column(
                  children: [
                    Text('End Book', style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      '${_endSeries ?? ''} $_endBook',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ],
                ),
                Container(width: 1, height: 35, color: Colors.grey.shade300),
                Column(
                  children: [
                    Text('Total Books', style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      '$totalBooks',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green.shade700),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (isSeriesMismatch) ...[
            const SizedBox(height: 10),
            Text(
              '⚠️ Warning: Start series ($_startSeries) does not match End series ($_endSeries)!',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.red.shade700, fontWeight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBold = false, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
