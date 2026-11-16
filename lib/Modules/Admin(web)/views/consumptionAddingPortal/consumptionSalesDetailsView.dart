import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import 'consumptionController.dart';

/// Modal dialog for entering and submitting daily sales for a customer
class ConsumptionSalesDetailsDialog extends StatefulWidget {
  final CustomerDetailsModel customer;

  const ConsumptionSalesDetailsDialog({
    super.key,
    required this.customer,
  });

  @override
  State<ConsumptionSalesDetailsDialog> createState() =>
      _ConsumptionSalesDetailsDialogState();
}

class _ConsumptionSalesDetailsDialogState
    extends State<ConsumptionSalesDetailsDialog> {
  // Bottle Controllers
  late TextEditingController _filledCt;
  late TextEditingController _returnCt;
  late TextEditingController _focCt;
  late TextEditingController _mFocCt;

  // Selected Payment Types
  final Set<String> _selectedPaymentTypes = {"CASH"};

  int get filledBottles => int.tryParse(_filledCt.text) ?? 0;
  int get returnBottles => int.tryParse(_returnCt.text) ?? 0;
  int get focBottles => int.tryParse(_focCt.text) ?? 0;
  int get mFocBottles => int.tryParse(_mFocCt.text) ?? 0;

  double get unitPrice => widget.customer.customerPrice;
  double get waterSubtotal => filledBottles * unitPrice;

  bool get isTaxExcluding =>
      (widget.customer.customerTaxCategory ?? "EXCLUDING").toUpperCase() ==
      "EXCLUDING";

  double get vatAmount => isTaxExcluding ? (waterSubtotal * 0.05) : 0.0;
  double get grandTotal => waterSubtotal + vatAmount;

  @override
  void initState() {
    super.initState();
    _filledCt = TextEditingController(text: "0");
    _returnCt = TextEditingController(text: "0");
    _focCt = TextEditingController(text: "0");
    _mFocCt = TextEditingController(text: "0");

    // If customer has credit approved, default to Credit
    if (widget.customer.approvedCreditCustomer == "YES" ||
        widget.customer.isCreditCustomer == "YES") {
      _selectedPaymentTypes.clear();
      _selectedPaymentTypes.add("CREDIT");
    }
  }

  @override
  void dispose() {
    _filledCt.dispose();
    _returnCt.dispose();
    _focCt.dispose();
    _mFocCt.dispose();
    super.dispose();
  }

  void _increment(TextEditingController ct, [int? max]) {
    int cur = int.tryParse(ct.text) ?? 0;
    if (max != null && cur >= max) return;
    setState(() {
      ct.text = (cur + 1).toString();
    });
  }

  void _decrement(TextEditingController ct) {
    int cur = int.tryParse(ct.text) ?? 0;
    if (cur > 0) {
      setState(() {
        ct.text = (cur - 1).toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ConsumptionController>(context);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      backgroundColor: Colors.white,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 650, maxHeight: 780),
        child: Column(
          children: [
            // Top Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: const BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_shopping_cart, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Add Consumption Daily Sale",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "Backfill sale for ${DateFormat('dd MMM yyyy (EEEE)').format(controller.selectedDate)}",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Customer Information Card
                    _buildCustomerInfoCard(controller),
                    const SizedBox(height: 20),

                    // 2. 5-Gallon Bottles Counter Card
                    _buildBottleSection(),
                    const SizedBox(height: 20),

                    // 3. Payment Methods
                    _buildPaymentSection(),
                    const SizedBox(height: 20),

                    // 4. Financial Calculation Summary
                    _buildSummaryCard(),
                  ],
                ),
              ),
            ),

            // Bottom Action Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: controller.isSubmittingSale
                        ? null
                        : () => Navigator.pop(context),
                    child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue3F9D,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: controller.isSubmittingSale ? null : () => _submitSale(controller),
                    icon: controller.isSubmittingSale
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                    label: Text(
                      controller.isSubmittingSale ? "Saving Sale..." : "Submit & Accept Sale",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // Customer Info Card
  // -------------------------------------------------------------
  Widget _buildCustomerInfoCard(ConsumptionController controller) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  widget.customer.roomNumber.isNotEmpty
                      ? "Room: ${widget.customer.roomNumber}"
                      : "Floor: ${widget.customer.floor}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.customer.customerName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                widget.customer.customerCode,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
          const Divider(height: 16),
          Wrap(
            spacing: 20,
            runSpacing: 8,
            children: [
              _infoItem(Icons.phone, widget.customer.customerPhone),
              _infoItem(Icons.apartment, "${widget.customer.buildingName} (${widget.customer.buildingNumber})"),
              _infoItem(Icons.route, "Route: ${widget.customer.route}"),
              _infoItem(Icons.water_drop, "Price: AED ${widget.customer.customerPrice.toStringAsFixed(2)}"),
              _infoItem(
                Icons.receipt_long,
                "Tax: ${widget.customer.customerTaxCategory ?? 'EXCLUDING'}",
              ),
              _infoItem(
                Icons.inventory_2,
                "Current DSR Bottles: ${widget.customer.dsrBottles}",
              ),
              if (widget.customer.approvedFocBottles > 0)
                _infoItem(
                  Icons.card_giftcard,
                  "Approved FOC: ${widget.customer.approvedFocBottles}",
                  color: Colors.green.shade700,
                ),
              if ((widget.customer.approvedMarketingFocBottles ?? 0) > 0)
                _infoItem(
                  Icons.local_offer,
                  "Approved MFOC: ${widget.customer.approvedMarketingFocBottles}",
                  color: Colors.purple.shade700,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String text, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color ?? Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: color ?? Colors.grey.shade800,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------
  // 5-Gallon Bottles Counter Section
  // -------------------------------------------------------------
  Widget _buildBottleSection() {
    final appFoc = widget.customer.approvedFocBottles;
    final appMfoc = widget.customer.approvedMarketingFocBottles ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/icons/water_bottle.png', width: 20, height: 20, errorBuilder: (_, __, ___) => const Icon(Icons.water, color: blue3F9D)),
              const SizedBox(width: 8),
              const Text(
                "5-Gallon Bottles Quantity",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: blue3F9D,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Row 1: Filled Bottles & Return Empty Bottles
          Row(
            children: [
              Expanded(
                child: _buildCounterField(
                  label: "Filled Bottles",
                  controller: _filledCt,
                  color: Colors.blue.shade700,
                  onIncrement: () => _increment(_filledCt),
                  onDecrement: () => _decrement(_filledCt),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildCounterField(
                  label: "Empty / Return",
                  controller: _returnCt,
                  color: Colors.orange.shade800,
                  onIncrement: () => _increment(_returnCt),
                  onDecrement: () => _decrement(_returnCt),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Row 2: FOC Bottles & MFOC Bottles (if applicable)
          Row(
            children: [
              Expanded(
                child: _buildCounterField(
                  label: "FOC Bottles ${appFoc > 0 ? '(Max $appFoc)' : ''}",
                  controller: _focCt,
                  color: Colors.green.shade700,
                  max: appFoc > 0 ? appFoc : null,
                  onIncrement: () => _increment(_focCt, appFoc > 0 ? appFoc : null),
                  onDecrement: () => _decrement(_focCt),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildCounterField(
                  label: "Marketing FOC ${appMfoc > 0 ? '(Max $appMfoc)' : ''}",
                  controller: _mFocCt,
                  color: Colors.purple.shade700,
                  max: appMfoc > 0 ? appMfoc : null,
                  onIncrement: () => _increment(_mFocCt, appMfoc > 0 ? appMfoc : null),
                  onDecrement: () => _decrement(_mFocCt),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterField({
    required String label,
    required TextEditingController controller,
    required Color color,
    int? max,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: onDecrement,
                icon: const Icon(Icons.remove, size: 18),
                color: Colors.grey.shade700,
                splashRadius: 18,
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (val) {
                    setState(() {});
                  },
                ),
              ),
              IconButton(
                onPressed: onIncrement,
                icon: const Icon(Icons.add, size: 18),
                color: Colors.grey.shade700,
                splashRadius: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------
  // Payment Type Selector
  // -------------------------------------------------------------
  Widget _buildPaymentSection() {
    final paymentOptions = ["CASH", "CREDIT", "CARD", "COUPON", "ONLINE"];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Payment Method",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: blue3F9D,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: paymentOptions.map((type) {
              final isSelected = _selectedPaymentTypes.contains(type);
              return ChoiceChip(
                label: Text(
                  type,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
                selected: isSelected,
                selectedColor: blue3F9D,
                backgroundColor: Colors.grey.shade100,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedPaymentTypes.clear();
                      _selectedPaymentTypes.add(type);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // Summary & Calculation Card
  // -------------------------------------------------------------
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _summaryRow("Filled Bottles", "$filledBottles x AED ${unitPrice.toStringAsFixed(2)}", "AED ${waterSubtotal.toStringAsFixed(2)}"),
          const SizedBox(height: 6),
          _summaryRow("Empty Bottles Returned", "$returnBottles", ""),
          if (focBottles > 0) ...[
            const SizedBox(height: 6),
            _summaryRow("FOC Bottles", "$focBottles", "AED 0.00"),
          ],
          if (mFocBottles > 0) ...[
            const SizedBox(height: 6),
            _summaryRow("Marketing FOC", "$mFocBottles", "AED 0.00"),
          ],
          const SizedBox(height: 6),
          _summaryRow(
            "VAT (5%)",
            isTaxExcluding ? "Tax Exclusive (+5%)" : "Tax Inclusive",
            "AED ${vatAmount.toStringAsFixed(2)}",
          ),
          const Divider(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Grand Total Amount",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                "AED ${grandTotal.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: blue3F9D,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String middle, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
        if (middle.isNotEmpty)
          Text(middle, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
      ],
    );
  }

  // -------------------------------------------------------------
  // Submit Action
  // -------------------------------------------------------------
  Future<void> _submitSale(ConsumptionController controller) async {
    if (filledBottles == 0 && returnBottles == 0 && focBottles == 0 && mFocBottles == 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please enter at least 1 filled, empty or FOC bottle"),
        backgroundColor: Colors.orange,
      ));
      return;
    }

    final pType = _selectedPaymentTypes.first;
    double cash = pType == "CASH" ? grandTotal : 0.0;
    double credit = pType == "CREDIT" ? grandTotal : 0.0;
    double card = pType == "CARD" ? grandTotal : 0.0;
    double coupon = pType == "COUPON" ? grandTotal : 0.0;
    double online = pType == "ONLINE" ? grandTotal : 0.0;

    final success = await controller.addConsumptionDailySale(
      context: context,
      customer: widget.customer,
      filledBottles: filledBottles,
      returnBottles: returnBottles,
      focBottles: focBottles,
      mFocBottles: mFocBottles,
      paymentTypes: _selectedPaymentTypes.toList(),
      cashAmount: cash,
      creditAmount: credit,
      cardAmount: card,
      couponAmount: coupon,
      onlineAmount: online,
      extraProductsMap: {},
    );

    if (success && mounted) {
      Navigator.pop(context);
    }
  }
}

