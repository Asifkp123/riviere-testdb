import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

// Product model
class Product {
  final String id;
  final String name;
  final double price;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 0,
  });

  double get total => price * quantity;
}

// Simple Product QR Scanner
class SimpleProductQRScanner extends StatefulWidget {
  final List<Product> products;
  final Function(List<Product>)? onPurchaseComplete;

  const SimpleProductQRScanner({
    Key? key,
    required this.products,
    this.onPurchaseComplete,
  }) : super(key: key);

  @override
  _SimpleProductQRScannerState createState() => _SimpleProductQRScannerState();
}

class _SimpleProductQRScannerState extends State<SimpleProductQRScanner> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool isFlashOn = false;
  bool isScanning = true;
  String? lastScannedCode;

  List<Product> get products => widget.products;

  int get totalItems => products.fold(0, (sum, product) => sum + product.quantity);
  double get totalAmount => products.fold(0.0, (sum, product) => sum + product.total);

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    } else if (Platform.isIOS) {
      controller?.resumeCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Camera view
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                _buildQRView(),
                _buildTopOverlay(),
                _buildScanStatus(),
              ],
            ),
          ),
          // Product list and total
          Expanded(
            flex: 2,
            child: _buildProductSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildQRView() {
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        borderColor: isScanning ? Colors.green : Colors.orange,
        borderRadius: 10,
        borderLength: 30,
        borderWidth: 8,
        cutOutSize: MediaQuery.of(context).size.width * 0.7,
      ),
    );
  }

  Widget _buildTopOverlay() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back button
            _buildOverlayButton(
              icon: Icons.arrow_back,
              onPressed: () => Navigator.pop(context),
            ),
            // Title
            const Text(
              'Scan Product QR',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(blurRadius: 2, color: Colors.black54)],
              ),
            ),
            // Flash toggle
            _buildOverlayButton(
              icon: isFlashOn ? Icons.flash_on : Icons.flash_off,
              onPressed: _toggleFlash,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanStatus() {
    return Positioned(
      top: 100,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: isScanning ? Colors.green.withOpacity(0.9) : Colors.orange.withOpacity(0.9),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            isScanning ? 'Scan QR Code' : 'Processing...',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverlayButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(25),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildProductSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Products list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return _buildProductTile(products[index]);
              },
            ),
          ),
          // Total and checkout
          _buildTotalSection(),
        ],
      ),
    );
  }

  Widget _buildProductTile(Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Product info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${product.price.toStringAsFixed(2)} each',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'QR Code: ${product.id}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            // Quantity controls
            Column(
              children: [
                // Quantity display
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: product.quantity > 0 ? Colors.green : Colors.grey[300],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Qty: ${product.quantity}',
                    style: TextStyle(
                      color: product.quantity > 0 ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Manual controls
                Row(
                  children: [
                    IconButton(
                      onPressed: product.quantity > 0 ? () => _decreaseQuantity(product) : null,
                      icon: const Icon(Icons.remove_circle),
                      color: Colors.red,
                    ),
                    IconButton(
                      onPressed: () => _increaseQuantity(product),
                      icon: const Icon(Icons.add_circle),
                      color: Colors.green,
                    ),
                  ],
                ),
                // Total for this product
                if (product.quantity > 0)
                  Text(
                    '\$${product.total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Summary
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Items: $totalItems',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Total: \$${totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: totalItems > 0 ? _clearAll : null,
                    icon: const Icon(Icons.clear),
                    label: const Text('Clear All'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: totalItems > 0 ? _completePurchase : null,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Complete'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      if (mounted && isScanning && scanData.code != null) {
        _handleScan(scanData.code!);
      }
    });
  }

  void _handleScan(String code) {
    // Find matching product
    Product? matchedProduct;
    for (var product in products) {
      if (product.id == code) {
        matchedProduct = product;
        break;
      }
    }

    if (matchedProduct != null) {
      // Valid product QR code
      setState(() {
        matchedProduct!.quantity++;
        lastScannedCode = code;
      });

      _showSuccess('${matchedProduct.name} added! Qty: ${matchedProduct.quantity}');
    } else {
      // Invalid QR code
      _showError('Invalid product QR code!');
    }

    _pauseScanning();
  }

  void _pauseScanning() {
    setState(() {
      isScanning = false;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          isScanning = true;
        });
      }
    });
  }

  void _increaseQuantity(Product product) {
    setState(() {
      product.quantity++;
    });
    _showSuccess('${product.name} added manually! Qty: ${product.quantity}');
  }

  void _decreaseQuantity(Product product) {
    if (product.quantity > 0) {
      setState(() {
        product.quantity--;
      });
      _showSuccess('${product.name} removed! Qty: ${product.quantity}');
    }
  }

  void _clearAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Items'),
        content: const Text('Remove all items from cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                for (var product in products) {
                  product.quantity = 0;
                }
              });
              _showSuccess('All items cleared');
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  void _completePurchase() {
    // Filter products with quantity > 0
    List<Product> purchasedProducts = products.where((p) => p.quantity > 0).toList();

    if (widget.onPurchaseComplete != null) {
      widget.onPurchaseComplete!(purchasedProducts);
    } else {
      Navigator.pop(context, purchasedProducts);
    }
  }

  Future<void> _toggleFlash() async {
    if (controller != null) {
      await controller!.toggleFlash();
      setState(() {
        isFlashOn = !isFlashOn;
      });
    }
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(milliseconds: 1200),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}

// Usage Example
class ShopScreen extends StatefulWidget {
  @override
  _ShopScreenState createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  // Your fixed product list (only 2 items)
  List<Product> products = [
    Product(id: 'PROD001', name: 'Coffee', price: 3.50),
    Product(id: 'PROD002', name: 'Sandwich', price: 7.99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Available Products',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...products.map((product) => Card(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: ListTile(
                title: Text(product.name),
                subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                trailing: Text('QR: ${product.id}'),
              ),
            )),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _openScanner,
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Start Shopping'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openScanner() async {
    // Reset quantities before shopping
    for (var product in products) {
      product.quantity = 0;
    }

    final List<Product>? purchasedItems = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SimpleProductQRScanner(
          products: products,
          onPurchaseComplete: (items) {
            Navigator.pop(context, items);
          },
        ),
      ),
    );

    if (purchasedItems != null && purchasedItems.isNotEmpty) {
      _showPurchaseSummary(purchasedItems);
    }
  }

  void _showPurchaseSummary(List<Product> items) {
    double total = items.fold(0.0, (sum, item) => sum + item.total);
    int totalQty = items.fold(0, (sum, item) => sum + item.quantity);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Purchase Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...items.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${item.name} x${item.quantity}'),
                  Text('\$${item.total.toStringAsFixed(2)}'),
                ],
              ),
            )),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total ($totalQty items):'),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}