
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import '../../Sales Executive/views/stockTransferScreen/transfer_for_salesexecutives.dart';
import '../Controllers/casher_controller.dart';


class CashierCouponTransferPage extends StatefulWidget {
  final String cashierId;
  final String regionId;

  const CashierCouponTransferPage({
    super.key,
    required this.cashierId,
    required this.regionId,
  });

  @override
  State<CashierCouponTransferPage> createState() => _CashierCouponTransferPageState();
}
class _CashierCouponTransferPageState extends State<CashierCouponTransferPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text('Coupon Transfer'),
        backgroundColor: whiteFFFF,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: Consumer<CashierProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 45,
              child: FloatingActionButton.extended(
                onPressed: provider.isValidatingCouponStock || provider.isSubmittingCouponTransfer
                    ? null
                    : () => _handleSubmit(provider),
                backgroundColor: blue3F9D,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                label: provider.isValidatingCouponStock
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text(
                  'Submit',
                  style: TextStyle(fontSize: 24, color: Colors.white,fontWeight: FontWeight.w400),
                ),
              ),
            ),
          );
        },
      ),      body: Consumer<CashierProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 80),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _buildStaffTypeTabs(provider),

                    SizedBox(height: 20),

                    _buildStaffDropdown(provider),

                    SizedBox(height: 20),


                    Text(
                      'Loading',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10),

                    provider.isFetchingCoupons
                        ? Center(
                      child: Column(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Loading coupons...'),
                        ],
                      ),
                    )
                        : provider.couponList.isEmpty
                        ? Padding(
                      padding: EdgeInsets.all(10),
                      child: Text('No Coupons Available'),
                    )
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.couponList.length,

                      itemBuilder: (context, index) {
                        final coupon = provider.couponList[index];
                        final focusNode = provider.getCouponFocusNode(index);

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            controller: provider.loadingCouponControllers[coupon.couponId]!,
                            iconData: Icons.arrow_upward_outlined,
                            productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: coupon.name,
                            packageImagePath: 'assets/icons/package-received.png',
                            productId: coupon.couponId,
                            // focusNode: focusNode,
                            // fieldIndex: index,
                            onSubmitted: (_) =>
                                provider.handleCouponEnterKey(fieldIndex: index),
                            onChanged: (value) {
                              if (provider.unloadingCouponControllers.values
                                  .any((c) => c.text.trim().isNotEmpty)) {
                                provider.loadingCouponControllers[coupon.couponId]?.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Clear Unloading section first!'),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                                return;
                              }
                              provider.couponTransferType = 'LOADING';
                              if (value.isNotEmpty && value.trim().isNotEmpty) {
                                provider.checkCouponStockRealTime(
                                  coupon.couponId,
                                  coupon.name,
                                  value,
                                  context, widget.cashierId
                                );
                              }
                            },
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Unloading',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10),

                    provider.isFetchingCoupons
                        ? SizedBox.shrink()
                        : provider.couponList.isEmpty
                        ? Padding(
                      padding: EdgeInsets.all(10),
                      child: Text('No Coupons Available'),
                    )
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.couponList.length,
                      itemBuilder: (context, index) {
                        final coupon = provider.couponList[index];
                        final focusNode = provider.getCouponFocusNode(index); // reuse or create separate if needed

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            controller: provider.unloadingCouponControllers[coupon.couponId]!,
                            iconData: Icons.arrow_downward_sharp,
                            productColor: redD0CA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: coupon.name,
                            packageImagePath: 'assets/icons/package-received.png',
                            productId: coupon.couponId,
                            // focusNode: focusNode,
                            // fieldIndex: index,
                            onSubmitted: (_) =>
                                provider.handleCouponEnterKey(fieldIndex: index),
                            onChanged: (value) {
                              if (provider.loadingCouponControllers.values
                                  .any((c) => c.text.trim().isNotEmpty)) {
                                provider.unloadingCouponControllers[coupon.couponId]?.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Clear Loading section first!'),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                                return;
                              }
                              provider.couponTransferType = 'UNLOADING';
                              if (value.isNotEmpty && value.trim().isNotEmpty) {
                                provider.checkCouponStockRealTime(
                                  coupon.couponId,
                                  coupon.name,
                                  value,
                                  context,
                                  widget.cashierId,
                                );
                              }
                            },
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),


              if (provider.isSubmittingCouponTransfer)
                Container(
                  color: Colors.black26,
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 16),
                            Text('Processing coupon transfer...'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStaffTypeTabs(CashierProvider provider) {
    return Row(
      children: [
        Expanded(
          child: _buildTab('Sales Man', provider),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _buildTab('Driver', provider),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _buildTab('Sales Executive', provider),
        ),
      ],
    );
  }

  Widget _buildTab(String type, CashierProvider provider) {
    bool isSelected = provider.selectedStaffType == type;
    return GestureDetector(
      onTap: () => provider.selectStaffType(type),
      child: Container(
        height: 35,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF008ED0) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            type,
            style: TextStyle(
              color: isSelected ? Colors.white : Color(0xFF111111),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStaffDropdown(CashierProvider provider) {
    if (provider.isFetchingStaff) {
      return Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select ${provider.selectedStaffType}',
          style: TextStyle(fontSize: 14, color: grey5454, fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 10),

        provider.selectedStaff != null
            ? Column(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          provider.selectedStaff!.staffName,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          provider.selectedStaff!.staffPhoneNumber,
                          style: TextStyle(color: Colors.grey),
                        ),
                        if (provider.selectedStaff!.staffRoute != null)
                          Text(
                            'Route: ${provider.selectedStaff!.staffRoute!.join(", ")}',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.red),
                    onPressed: () {
                      provider.clearSelectedStaff();
                      provider.selectedStaffCoupons.clear();
                      provider.notifyListeners();
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 12),
            Center(
              child: Container(
                width: 400,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 15, color: Colors.blue.shade700),
                        SizedBox(width: 4),
                        Text(
                          'In-Hand Coupons',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),

                    provider.isFetchingStaffCoupons
                        ? Center(child: CircularProgressIndicator(strokeWidth: 2))
                        : provider.selectedStaffCoupons.isEmpty
                        ? Text('No coupons', style: TextStyle(color: Colors.grey, fontSize: 12))
                        : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: provider.selectedStaffCoupons.map((coupon) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  coupon['name'],
                                  style: TextStyle(fontSize: 11, color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 6),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Color(0xFF2E7D32),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${coupon['stock']}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
            : Autocomplete<StaffModel>(
          key: ValueKey(provider.selectedStaffType),
          optionsBuilder: (TextEditingValue textEditingValue) {
            List<StaffModel> currentList = [];

            if (provider.selectedStaffType == 'Sales Man') {
              currentList = provider.salesManList;
            } else if (provider.selectedStaffType == 'Driver') {
              currentList = provider.driverList;
            } else {
              currentList = provider.salesExecutiveList;
            }

            if (textEditingValue.text.isEmpty) {
              return currentList;
            }
            return currentList.where((staff) {
              return staff.staffName
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          displayStringForOption: (StaffModel staff) => staff.staffName,
          onSelected: (StaffModel staff) {
            provider.selectedStaff = staff;
            provider.notifyListeners();
            provider.fetchSelectedStaffCoupons(staff.staffId);
          },
          fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                hintText: 'Search ${provider.selectedStaffType}...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: Icon(Icons.search),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: MediaQuery.of(context).size.width - 32,
                  constraints: BoxConstraints(maxHeight: 200),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final staff = options.elementAt(index);
                      return ListTile(
                        title: Text(staff.staffName),
                        subtitle: Text(staff.staffPhoneNumber),
                        onTap: () => onSelected(staff),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  void _handleSubmit(CashierProvider provider) async {
    if (provider.selectedStaff == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a ${provider.selectedStaffType}'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    bool hasCoupon = false;
    for (var c in provider.loadingCouponControllers.values) {
      if (c.text.trim().isNotEmpty) { hasCoupon = true; break; }
    }
    if (!hasCoupon) {
      for (var c in provider.unloadingCouponControllers.values) {
        if (c.text.trim().isNotEmpty) { hasCoupon = true; break; }
      }
    }
    if (!hasCoupon) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter at least one coupon quantity'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    bool isValid = await provider.validateCouponStockBeforeSubmit(context,widget.cashierId);
    if (!isValid) return;
    _showPreviewDialog(provider);
  }

  void _showPreviewDialog(CashierProvider provider) {
    List<Map<String, dynamic>> transferItems = [];

    for (var coupon in provider.couponList) {
      int loadingQty = int.tryParse(
          provider.loadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ?? 0;
      int unloadingQty = int.tryParse(
          provider.unloadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ?? 0;

      if (loadingQty > 0) {
        transferItems.add({
          'name': coupon.name,
          'quantity': loadingQty,
          'type': 'LOADING',
          'serialNumber': coupon.serialNumber,
          'leafCount': coupon.leafCount,
        });
      }
      if (unloadingQty > 0) {
        transferItems.add({
          'name': coupon.name,
          'quantity': unloadingQty,
          'type': 'UNLOADING',
          'serialNumber': coupon.serialNumber,
          'leafCount': coupon.leafCount,
        });
      }
    }
    final selectedInHand = provider.selectedStaffCoupons.where((coupon) {
      final couponName = (coupon['name'] ?? '').toString().trim().toLowerCase();
      return transferItems.any((item) =>
      item['name'].toString().trim().toLowerCase() == couponName);
    }).toList();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.45,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Transfer Preview',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111111),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3F9DFF).withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF3F9DFF).withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TRANSFER TO',
                          style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          provider.selectedStaff!.staffName,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2C3F54)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${provider.selectedStaff!.staffJobRole} • ${provider.selectedStaff!.staffPhoneNumber}",
                          style: const TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'Current In-Hand Coupons',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Color(0xFF111111)),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: selectedInHand.isEmpty
                        ? const Center(child: Text('No selected coupons', style: TextStyle(color: Colors.grey)))
                        : SingleChildScrollView(
                      child: Column(
                        children: selectedInHand.map((coupon) {
                          final String couponName = (coupon['name'] ?? '').toString().trim();
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    couponName,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue.shade700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade100,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${coupon['stock'] ?? 0}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue.shade900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Selected Items',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Color(0xFF111111)),
                  ),
                  const SizedBox(height: 10),


                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: transferItems.map((item) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: const Color(0xFFEBEBEB)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                // Coupon Image/Icon
                                Container(
                                  width: 45,
                                  height: 45,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF7F7F7),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.asset(
                                    'assets/coupen_Img.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 15),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['name'],
                                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            'Serial: ${item['serialNumber'] ?? 'N/A'}',
                                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                                          ),
                                          const SizedBox(width: 12),
                                          Text(
                                            'Leafs: ${item['leafCount'] ?? 0}',
                                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFBAFFD4).withOpacity(0.3), // Light Green
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "${item['quantity']}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: const Text('Edit Selection', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            provider.submitCouponTransfer(context, widget.cashierId);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text(
                              'Confirm & Transfer',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)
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
      },
    );
  }
}
