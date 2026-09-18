import 'package:flutter/material.dart';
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

  @override
  void dispose() {
    _barcodeController.dispose();
    super.dispose();
  }

  Future<void> _processBarcode(String rawCode) async {
    final trimmed = rawCode.trim().toUpperCase();
    if (trimmed.isEmpty || _isProcessing) return;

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
      if (mounted) {
        setState(() => _isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        children: [
          const Icon(Icons.qr_code_scanner, color: blue3F9D),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Scan & Redeem Leaf',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: Icon(_showCamera ? Icons.keyboard : Icons.camera_alt, color: blue3F9D),
            tooltip: _showCamera ? 'Manual Entry' : 'Camera Scanner',
            onPressed: () {
              setState(() => _showCamera = !_showCamera);
            },
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_showCamera) ...[
              SizedBox(
                height: 200,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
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
              const SizedBox(height: 12),
            ],
            const Text(
              'Leaf Barcode Number',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _barcodeController,
              textCapitalization: TextCapitalization.characters,
              enabled: !_isProcessing,
              decoration: InputDecoration(
                hintText: 'e.g. AA379523',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                suffixIcon: _isProcessing
                    ? const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                        ),
                      )
                    : IconButton(
                        icon: const Icon(Icons.check_circle, color: blue3F9D),
                        onPressed: () => _processBarcode(_barcodeController.text),
                      ),
              ),
              onFieldSubmitted: (val) => _processBarcode(val),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tip: Scan or enter the continuous serial barcode printed on the physical leaf ticket.',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isProcessing ? null : () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: blue3F9D,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: _isProcessing ? null : () => _processBarcode(_barcodeController.text),
          child: _isProcessing
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : const Text('Verify & Redeem', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
