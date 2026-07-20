import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

class ProductListItem extends StatefulWidget {
  final int index;

  const ProductListItem({Key? key, required this.index}) : super(key: key);

  @override
  State<ProductListItem> createState() => _ProductListItemState();
}

class _ProductListItemState extends State<ProductListItem> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late int _lastSyncQuantity;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    _lastSyncQuantity = -1;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _updateQuantity();
    }
  }

  void _updateQuantity() {
    final provider = Provider.of<SalesManProvider>(context, listen: false);
    if (widget.index < 0 || widget.index >= provider.allProductListForRegionVicePhoneOrder.length) return;

    final product = provider.allProductListForRegionVicePhoneOrder[widget.index];
    final enteredText = _controller.text.trim();
    final value = int.tryParse(enteredText);

    if (value == null || value < 1 || enteredText.length > 5) {
      _controller.text = product.quantity.toString();
    } else {
      provider.setProductQuantity(widget.index, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, provider, child) {
        final product = provider.allProductListForRegionVicePhoneOrder[widget.index];

        if (_lastSyncQuantity != product.quantity) {
          _controller.text = product.quantity.toString();
          _lastSyncQuantity = product.quantity;
          if (_focusNode.hasFocus) {
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
          }
        }

        return Card(
          color: clFFFFFF,
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Product Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    product.productImage,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),

                // Product Name
                Expanded(
                  child: Text(
                    product.productName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),

                // Quantity Controls
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      // Decrement Button
                      IconButton(
                        onPressed: () {
                          provider.decrementQuantity(widget.index);
                        },
                        icon: const Icon(Icons.remove),
                        iconSize: 20,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        padding: EdgeInsets.zero,
                      ),

                      // Quantity Display
                      SizedBox(
                        width: 50,
                        child: TextFormField(
                          controller: _controller,
                          focusNode: _focusNode,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(5),
                          ],
                          onFieldSubmitted: (_) => _updateQuantity(),
                          onEditingComplete: () => _updateQuantity(),
                        ),
                      ),

                      // Increment Button
                      IconButton(
                        onPressed: () {
                          provider.incrementQuantity(widget.index);
                        },
                        icon: const Icon(Icons.add),
                        iconSize: 20,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CouponListItem extends StatefulWidget {
  final int index;

  const CouponListItem({Key? key, required this.index}) : super(key: key);

  @override
  State<CouponListItem> createState() => _CouponListItemState();
}

class _CouponListItemState extends State<CouponListItem> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late int _lastSyncQuantity;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    _lastSyncQuantity = -1;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _updateQuantity();
    }
  }

  void _updateQuantity() {
    final provider = Provider.of<SalesManProvider>(context, listen: false);
    if (widget.index < 0 || widget.index >= provider.couponsByRegionList.length) return;

    final coupon = provider.couponsByRegionList[widget.index];
    final enteredText = _controller.text.trim();
    final value = int.tryParse(enteredText);

    if (value == null || value < 1 || enteredText.length > 5) {
      _controller.text = coupon.quantity.toString();
    } else if (value > coupon.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            coupon.stock <= 0
                ? "No stock available for ${coupon.name}"
                : "Stock limit reached for ${coupon.name}",
            style: GoogleFonts.poppins(fontSize: 12),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
      provider.setCouponQuantity(widget.index, coupon.stock);
    } else {
      provider.setCouponQuantity(widget.index, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, provider, child) {
        final coupon = provider.couponsByRegionList[widget.index];

        if (_lastSyncQuantity != coupon.quantity) {
          _controller.text = coupon.quantity.toString();
          _lastSyncQuantity = coupon.quantity;
          if (_focusNode.hasFocus) {
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
          }
        }

        return Card(
          color: clFFFFFF,
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    coupon.couponImage,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey,
                          size: 32,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coupon.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${coupon.couponPrice} AED",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        provider.decrementCouponQuantity(widget.index);
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    SizedBox(
                      width: 50,
                      child: TextFormField(
                        controller: _controller,
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(5),
                        ],
                        onFieldSubmitted: (_) => _updateQuantity(),
                        onEditingComplete: () => _updateQuantity(),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (coupon.stock <= 0 || coupon.quantity >= coupon.stock) {
                          final String message = coupon.stock <= 0
                              ? "No stock available for ${coupon.name}"
                              : "Stock limit reached for ${coupon.name}";

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                message,
                                style: GoogleFonts.poppins(fontSize: 12),
                              ),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 2),
                            ),
                          );

                          return;
                        }

                        provider.incrementCouponQuantity(widget.index);
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
