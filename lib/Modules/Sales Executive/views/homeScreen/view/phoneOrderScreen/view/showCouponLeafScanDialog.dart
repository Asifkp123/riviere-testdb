import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

class ShowCouponLeafScanDialog extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final String fromWhere;

  const ShowCouponLeafScanDialog({
    Key? key,
    required this.customerData,
    required this.fromWhere,
  }) : super(key: key);

  @override
  State<ShowCouponLeafScanDialog> createState() => _ShowCouponLeafScanDialogState();
}

class _ShowCouponLeafScanDialogState extends State<ShowCouponLeafScanDialog> {
  final TextEditingController _barcodeController = TextEditingController();
  bool _isProcessing = false;
  bool _showCamera = false;
  int _lastScanMillis = 0;

  @override
  void dispose() {
    _barcodeController.dispose();
    super.dispose();
  }

  Future<void> _processBarcode(String rawCode) async {
    final trimmed = rawCode.trim().toUpperCase();
    if (trimmed.isEmpty || _isProcessing) return;

    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - _lastScanMillis < 2500) {
      debugPrint("UI Debounce: ignoring rapid barcode scan for $trimmed");
      return;
    }
    _lastScanMillis = now;

    setState(() => _isProcessing = true);

    try {
      final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);

      final leafItem = await salesExPro.scanAndRedeemCouponLeaf(
        rawCode: trimmed,
        customerData: widget.customerData,
        fromWhere: widget.fromWhere,
        salesmanPro: salesmanPro,
        context: context,
      );

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Leaf ${leafItem['leafBarcode']} (Book ${leafItem['bookId']}, Leaf #${leafItem['leafIndex']}) verified & redeemed!',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (err) {
      debugPrint("Invalid coupon scan error: $err");
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid coupon'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.qr_code_scanner, color: blue3F9D, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Scan & Redeem Leaf',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      setState(() => _showCamera = !_showCamera);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _showCamera ? blue3F9D : blueF3FF,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _showCamera ? Icons.keyboard : Icons.camera_alt_outlined,
                        color: _showCamera ? whiteFFFF : blue3F9D,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Camera Scanner preview
              if (_showCamera) ...[
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: QRScannerWidget(
                      onQRScanned: (data) {
                        if (!_isProcessing) {
                          _barcodeController.text = data;
                          _processBarcode(data);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // Label
              Text(
                'Leaf Barcode Number',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: black4D,
                ),
              ),
              const SizedBox(height: 8),

              // Text Field
              Container(
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: greyEAED, width: 1.2),
                ),
                child: TextFormField(
                  controller: _barcodeController,
                  textCapitalization: TextCapitalization.characters,
                  enabled: !_isProcessing,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                  decoration: InputDecoration(
                    hintText: 'e.g. AA379523',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: grey8080,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    suffixIcon: _isProcessing
                        ? const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                            ),
                          )
                        : IconButton(
                            icon: const Icon(Icons.check_circle_rounded, color: blue3F9D),
                            onPressed: () => _processBarcode(_barcodeController.text),
                          ),
                  ),
                  onFieldSubmitted: (val) => _processBarcode(val),
                ),
              ),
              const SizedBox(height: 8),

              // Help tip
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline, size: 14, color: grey8080),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Scan or enter the continuous serial barcode printed on the physical leaf ticket.',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: grey8080,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isProcessing ? null : () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(
                        color: grey6666,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue3F9D,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isProcessing ? null : () => _processBarcode(_barcodeController.text),
                    child: _isProcessing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2, color: whiteFFFF),
                          )
                        : Text(
                            'Verify & Redeem',
                            style: GoogleFonts.poppins(
                              color: whiteFFFF,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
