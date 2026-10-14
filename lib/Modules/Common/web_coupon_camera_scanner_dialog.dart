import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../Constants/myColors.dart';

/// Clean and extract coupon book or series+book number from any barcode or text.
/// Correctly translates continuous leaf numbers (e.g. 6+ digits) back to parent book number.
String cleanCouponBarcode(
  String raw, {
  int leafCount = 11,
  bool keepSeries = true,
}) {
  final clean = raw.trim().toUpperCase();
  if (clean.isEmpty) return '';

  // 1. Pure numeric (e.g. 100, 34503, or leaf 379523)
  if (RegExp(r'^\d+$').hasMatch(clean)) {
    final numVal = int.tryParse(clean);
    if (numVal != null) {
      if (clean.length >= 6 && leafCount > 0) {
        // Continuous leaf barcode: reverse calculate book number
        final estimatedBook = ((numVal - 1) ~/ leafCount) + 1;
        return estimatedBook.toString();
      }
      return clean;
    }
  }

  // 2. Series prefix + digits (e.g. AA100, AA34503, or leaf AA379523)
  final match = RegExp(r'^([A-Z\-_/\s]*?)(\d+)$').firstMatch(clean);
  if (match != null) {
    final prefix = match.group(1)!.replaceAll(RegExp(r'[^A-Z]'), '');
    final numStr = match.group(2)!;
    final numVal = int.tryParse(numStr);
    if (numVal != null) {
      int bookNum = numVal;
      if (numStr.length >= 6 && leafCount > 0) {
        bookNum = ((numVal - 1) ~/ leafCount) + 1;
      }
      if (keepSeries && prefix.isNotEmpty) {
        return '$prefix$bookNum';
      }
      return bookNum.toString();
    }
  }

  // 3. Fallback: extract digits
  final digits = clean.replaceAll(RegExp(r'[^0-9]'), '');
  return digits.isNotEmpty ? digits : clean;
}

/// Unified Camera Barcode Scanner Dialog for Web & Mobile.
/// Supports both single-code capture (auto-closes on scan) and
/// continuous multi-barcode capture with live chip previews.
class WebCouponCameraScannerDialog extends StatefulWidget {
  final String title;
  final String? subtitle;
  final bool continuousMode;
  final int leafCount;
  final bool keepSeries;
  final List<String> initialCodes;

  const WebCouponCameraScannerDialog({
    super.key,
    this.title = 'Scan Coupon Barcode',
    this.subtitle,
    this.continuousMode = false,
    this.leafCount = 11,
    this.keepSeries = true,
    this.initialCodes = const [],
  });

  /// Opens the dialog in Single Scan mode. Returns the cleaned code or null if cancelled.
  static Future<String?> scanSingle(
    BuildContext context, {
    String title = 'Scan Coupon Barcode',
    String? subtitle,
    int leafCount = 11,
    bool keepSeries = true,
  }) async {
    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => WebCouponCameraScannerDialog(
        title: title,
        subtitle: subtitle,
        continuousMode: false,
        leafCount: leafCount,
        keepSeries: keepSeries,
      ),
    );
  }

  /// Opens the dialog in Continuous Multi-Scan mode. Returns list of scanned codes.
  static Future<List<String>?> scanContinuous(
    BuildContext context, {
    String title = 'Scan Coupon Books',
    String? subtitle,
    int leafCount = 11,
    bool keepSeries = true,
    List<String> initialCodes = const [],
  }) async {
    return showDialog<List<String>>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => WebCouponCameraScannerDialog(
        title: title,
        subtitle: subtitle,
        continuousMode: true,
        leafCount: leafCount,
        keepSeries: keepSeries,
        initialCodes: initialCodes,
      ),
    );
  }

  @override
  State<WebCouponCameraScannerDialog> createState() =>
      _WebCouponCameraScannerDialogState();
}

class _WebCouponCameraScannerDialogState
    extends State<WebCouponCameraScannerDialog>
    with SingleTickerProviderStateMixin {
  late MobileScannerController _scannerController;
  late AnimationController _animController;
  late Animation<double> _laserAnim;

  final TextEditingController _manualInputController = TextEditingController();
  final List<String> _scannedCodes = [];

  bool _isProcessingScan = false;
  String? _lastScannedDisplay;
  DateTime? _lastScanTime;

  @override
  void initState() {
    super.initState();
    _scannedCodes.addAll(widget.initialCodes);

    _scannerController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      returnImage: false,
    );

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _laserAnim = Tween<double>(begin: 0.08, end: 0.92).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    _scannerController.dispose();
    _manualInputController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_isProcessingScan) return;

    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw != null && raw.trim().isNotEmpty) {
        _handleScannedRaw(raw.trim());
        break;
      }
    }
  }

  void _handleScannedRaw(String raw) {
    final now = DateTime.now();
    // Cooldown debouncer of 900ms
    if (_lastScanTime != null &&
        now.difference(_lastScanTime!).inMilliseconds < 900) {
      return;
    }
    _lastScanTime = now;

    final cleaned = cleanCouponBarcode(
      raw,
      leafCount: widget.leafCount,
      keepSeries: widget.keepSeries,
    );

    if (cleaned.isEmpty) return;

    // Haptic / audio feedback
    HapticFeedback.mediumImpact();

    if (!widget.continuousMode) {
      // Single Scan Mode: flash confirmation and pop
      setState(() {
        _isProcessingScan = true;
        _lastScannedDisplay = cleaned;
      });

      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) {
          Navigator.of(context).pop(cleaned);
        }
      });
    } else {
      // Continuous Multi-Scan Mode:
      if (!_scannedCodes.contains(cleaned)) {
        setState(() {
          _scannedCodes.add(cleaned);
          _lastScannedDisplay = cleaned;
        });
      } else {
        // Already scanned hint
        setState(() {
          _lastScannedDisplay = '$cleaned (Already Added)';
        });
      }
    }
  }

  void _submitManual() {
    final text = _manualInputController.text.trim();
    if (text.isEmpty) return;
    _manualInputController.clear();
    _handleScannedRaw(text);
  }

  @override
  Widget build(BuildContext context) {
    const isWeb = kIsWeb;
    final dialogWidth = MediaQuery.of(context).size.width > 600 ? 520.0 : 360.0;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Container(
          width: dialogWidth,
          constraints: const BoxConstraints(maxHeight: 680),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A), // Sleek dark slate
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: const Color(0xFF334155), width: 1.2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Header Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: blue3F9D.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.qr_code_scanner,
                          color: Color(0xFF60A5FA), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            widget.subtitle ??
                                (widget.continuousMode
                                    ? 'Continuous scan: point camera at coupons'
                                    : 'Align coupon barcode within frame'),
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Camera switch button
                    IconButton(
                      icon: const Icon(Icons.cameraswitch_outlined,
                          color: Color(0xFFCBD5E1), size: 20),
                      tooltip: 'Switch Camera',
                      onPressed: () => _scannerController.switchCamera(),
                    ),
                    // Torch button (non-web)
                    if (!isWeb)
                      IconButton(
                        icon: const Icon(Icons.flash_on_outlined,
                            color: Color(0xFFCBD5E1), size: 20),
                        tooltip: 'Toggle Flash',
                        onPressed: () => _scannerController.toggleTorch(),
                      ),
                    // Close button
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Color(0xFF94A3B8), size: 22),
                      tooltip: 'Close',
                      onPressed: () {
                        if (widget.continuousMode) {
                          Navigator.of(context).pop(_scannedCodes);
                        } else {
                          Navigator.of(context).pop(null);
                        }
                      },
                    ),
                  ],
                ),
              ),

              const Divider(color: Color(0xFF1E293B), height: 1),

              // 2. Camera Viewfinder Section
              Padding(
                padding: const EdgeInsets.all(16),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Camera Preview
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            MobileScanner(
                              controller: _scannerController,
                              onDetect: _onDetect,
                              errorBuilder: (context, error, child) {
                                return Container(
                                  color: const Color(0xFF1E293B),
                                  padding: const EdgeInsets.all(20),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                            Icons.videocam_off_outlined,
                                            size: 40,
                                            color: Color(0xFFEF4444)),
                                        const SizedBox(height: 10),
                                        const Text(
                                          'Camera access not available',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Please check browser camera permissions or type barcode below.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.grey.shade400,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),

                            // Scanning aim guide frame
                            AnimatedBuilder(
                              animation: _animController,
                              builder: (context, child) {
                                return LayoutBuilder(
                                  builder: (context, constraints) {
                                    final width = constraints.maxWidth;
                                    final height = constraints.maxHeight;
                                    final boxWidth = width * 0.72;
                                    final boxHeight = height * 0.55;
                                    final laserTop =
                                        (height - boxHeight) / 2 +
                                            (boxHeight * _laserAnim.value);

                                    return Stack(
                                      children: [
                                        // Dim background around reticle
                                        Center(
                                          child: Container(
                                            width: boxWidth,
                                            height: boxHeight,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: _isProcessingScan
                                                    ? Colors.greenAccent
                                                    : const Color(0xFF38BDF8),
                                                width: 2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: (_isProcessingScan
                                                          ? Colors.greenAccent
                                                          : const Color(0xFF38BDF8))
                                                      .withValues(alpha: 0.25),
                                                  blurRadius: 10,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        // Scanning laser line
                                        Positioned(
                                          top: laserTop,
                                          left: (width - boxWidth) / 2 + 10,
                                          width: boxWidth - 20,
                                          child: Container(
                                            height: 2.5,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.transparent,
                                                  _isProcessingScan
                                                      ? Colors.greenAccent
                                                      : const Color(0xFF38BDF8),
                                                  Colors.transparent,
                                                ],
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: _isProcessingScan
                                                      ? Colors.greenAccent
                                                      : const Color(0xFF38BDF8),
                                                  blurRadius: 6,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Detected Badge Overlay (on successful scan)
                    if (_lastScannedDisplay != null)
                      Positioned(
                        bottom: 12,
                        child: AnimatedOpacity(
                          opacity: 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.check_circle_outline,
                                    size: 16, color: Colors.white),
                                const SizedBox(width: 6),
                                Text(
                                  _lastScannedDisplay!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // 3. Continuous Mode Scanned Chips List
              if (widget.continuousMode) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Scanned Books (${_scannedCodes.length})',
                        style: const TextStyle(
                          color: Color(0xFFE2E8F0),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (_scannedCodes.isNotEmpty)
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _scannedCodes.clear();
                              _lastScannedDisplay = null;
                            });
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Clear All',
                            style: TextStyle(
                              color: Color(0xFFF87171),
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _scannedCodes.isEmpty
                      ? Center(
                          child: Text(
                            'Point camera at coupon books to scan continuously',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                        )
                      : ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _scannedCodes.length,
                          separatorBuilder: (context, _) =>
                              const SizedBox(width: 6),
                          itemBuilder: (context, idx) {
                            final code = _scannedCodes[idx];
                            return Chip(
                              backgroundColor: const Color(0xFF1E293B),
                              side: const BorderSide(
                                  color: Color(0xFF334155), width: 1),
                              label: Text(
                                code,
                                style: const TextStyle(
                                  color: Color(0xFF67E8F9),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              deleteIcon: const Icon(Icons.close,
                                  size: 14, color: Color(0xFF94A3B8)),
                              onDeleted: () {
                                setState(() {
                                  _scannedCodes.removeAt(idx);
                                });
                              },
                            );
                          },
                        ),
                ),
                const SizedBox(height: 10),
              ],

              // 4. Manual Fallback Bar + Action Buttons
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                decoration: const BoxDecoration(
                  color: Color(0xFF0F172A),
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(16)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: const Color(0xFF334155), width: 1),
                            ),
                            child: TextField(
                              controller: _manualInputController,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Or type barcode manually...',
                                hintStyle: TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 12,
                                ),
                                isDense: true,
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                              ),
                              onSubmitted: (_) => _submitManual(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 38,
                          child: ElevatedButton(
                            onPressed: _submitManual,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2563EB),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                            ),
                            child: const Text('Add',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),

                    if (widget.continuousMode) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 42,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.check_rounded, size: 18),
                          label: Text(
                            'Done (${_scannedCodes.length} Added)',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF059669),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop(_scannedCodes);
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
