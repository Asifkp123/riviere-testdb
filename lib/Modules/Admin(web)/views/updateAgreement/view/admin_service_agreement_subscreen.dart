import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';

import '../../../../../../../Constants/my_functions.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Models/productModel.dart' as pm;

class AdminServiceAgreementSubscreen extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final String fromWhere;
  final String phoneOrderId;
  final String fromShiftLocation;

  const AdminServiceAgreementSubscreen(
      {super.key,
      required this.customerData,
      required this.fromWhere,
      this.phoneOrderId = '',
      required this.fromShiftLocation});

  @override
  State<AdminServiceAgreementSubscreen> createState() =>
      _AdminServiceAgreementSubscreenState();
}

class _AdminServiceAgreementSubscreenState
    extends State<AdminServiceAgreementSubscreen> {
  @override
  void initState() {
    super.initState();
    final adminPro = Provider.of<AdminProvider>(context, listen: false);
    
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      adminPro.initializeAgreementAd(widget.customerData);
    });
  }

  @override
  Widget build(BuildContext context) {
     CustomerDetailsModel oldData=widget.customerData;
    var height = MediaQuery.of(context).size.height;
    return Consumer<AdminProvider>(
        builder: (context, adminPro, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Update Agreement',
          height: height / 15,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Expanded(
                child: SingleChildScrollView(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Column 1: Five Gallon Bottle
                      Expanded(
                        child: _buildFiveGallonSection(adminPro, context),
                      ),
                      const SizedBox(width: 15),
                      // Column 2: Accessories and products
                      Expanded(
                        child: _buildAccessoriesSection(adminPro, context),
                      ),
                      const SizedBox(width: 15),
                      // Column 3: Coupens related
                      Expanded(
                        child: Column(
                          children: [
                            _buildCouponsSection(adminPro, context),
                            const SizedBox(height: 10),
                            _buildBuyCouponsSection(adminPro, context),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: PrimaryButton_Widget(
            showLoader: adminPro.updateAgreementLoader,
            text: 'Submit',
            onPressed: () {
              adminPro.submitUnifiedAgreementAd(
                context,
                customerData: widget.customerData,
                oldData: oldData,
              );
            },
          ),
        ),
      );
    });
  }

  Widget _buildFiveGallonSection(AdminProvider adminPro, BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: 700,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text_Widget(text: "Five Gallon Bottle", fontSize: font16, fontweight: wt600, color: blue3F9D),
            ],
          ),
          const SizedBox(height: 15),
          _buildCounterRow("Deposit", adminPro.currentFiveGallonDepositAd, adminPro.originalFiveGallonDepositAd, () => adminPro.decrementAdFiveGallonDeposit(), () => adminPro.incrementAdFiveGallonDeposit(), width),
          const SizedBox(height: 15),
          _buildCounterRow("Facility", adminPro.currentFiveGallonFacilityAd, adminPro.originalFiveGallonFacilityAd, () => adminPro.decrementAdFiveGallonFacility(), () => adminPro.incrementAdFiveGallonFacility(), width),
        ],
      ),
    );
  }

  Widget _buildCounterRow(String label, int current, int original, VoidCallback onMinus, VoidCallback onPlus, double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(text: label, fontSize: font14, fontweight: wt500),
              Text_Widget(text: "Original: $original", fontSize: font10, color: Colors.grey),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(onPressed: onMinus, icon: const Icon(Icons.remove_circle_outline, color: blue3F9D)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(4)),
              child: Text_Widget(text: current.toString(), fontSize: font16, fontweight: wt600),
            ),
            IconButton(onPressed: onPlus, icon: const Icon(Icons.add_circle_outline, color: blue3F9D)),
          ],
        ),
      ],
    );
  }

  // Widget _buildAccessoriesSection(AdminProvider adminPro, BuildContext context) {
  //   // Group products by category
  //   final groupedProducts = <String, List<pm.ProductModel>>{};
  //   for (var prod in adminPro.currentProductsAd) {
  //     final category = prod.productCategory ?? "Accessories";
  //     groupedProducts.putIfAbsent(category, () => []).add(prod);
  //   }
  //
  //   return Container(
  //     height: 700,
  //     padding: const EdgeInsets.all(16),
  //     margin: const EdgeInsets.only(bottom: 10),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(12),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text_Widget(text: "Accessories & Products", fontSize: font16, fontweight: wt600, color: blue3F9D),
  //             TextButton.icon(
  //               onPressed: () => _showAddProductDialog(adminPro, context),
  //               icon: const Icon(Icons.add, size: 18),
  //               label: const Text("Add Product"),
  //             ),
  //           ],
  //         ),
  //         const Divider(),
  //         Expanded(
  //           child: SingleChildScrollView(
  //             child: Column(
  //               children: [
  //                 if (adminPro.currentProductsAd.isEmpty)
  //                   const Center(child: Padding(padding: EdgeInsets.all(20), child: Text("No products added")))
  //                 else
  //                   ...groupedProducts.entries.map((group) {
  //                     final category = group.key;
  //                     final products = group.value;
  //                     return Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Padding(
  //                           padding: const EdgeInsets.symmetric(vertical: 8.0),
  //                           child: Text_Widget(
  //                             text: category,
  //                             fontSize: font14,
  //                             fontweight: wt600,
  //                             color: Colors.grey.shade700,
  //                           ),
  //                         ),
  //                         ...products.map((pm.ProductModel item) {
  //                           final originalQty = adminPro.originalProductsMapAd[item.productId] ?? 0;
  //                           final isNewItem = item.salesCount > originalQty;
  //                           return Padding(
  //                             padding: const EdgeInsets.symmetric(vertical: 8.0),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Row(
  //                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                                   children: [
  //                                     Expanded(
  //                                       child: Column(
  //                                         crossAxisAlignment: CrossAxisAlignment.start,
  //                                         children: [
  //                                           Text_Widget(text: item.productName, fontSize: font14, fontweight: wt500),
  //                                           Text_Widget(text: "Original Qty: $originalQty", fontSize: font10, color: Colors.grey),
  //                                         ],
  //                                       ),
  //                                     ),
  //                                     Row(
  //                                       children: [
  //                                         IconButton(
  //                                           onPressed: () => adminPro.decrementAdProductQty(item),
  //                                           icon: const Icon(Icons.remove_circle_outline, color: blue3F9D, size: 20),
  //                                         ),
  //                                         Container(
  //                                           constraints: const BoxConstraints(minWidth: 30),
  //                                           alignment: Alignment.center,
  //                                           child: Text_Widget(text: item.salesCount.toString(), fontSize: font14, fontweight: wt600),
  //                                         ),
  //                                         IconButton(
  //                                           onPressed: () => adminPro.incrementAdProductQty(item),
  //                                           icon: const Icon(Icons.add_circle_outline, color: blue3F9D, size: 20),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 Padding(
  //                                   padding: const EdgeInsets.only(left: 0.0),
  //                                   child: Row(
  //                                     children: [
  //                                       SizedBox(
  //                                         width: 100,
  //                                         child: RadioListTile<String>(
  //                                           title: const Text("Sale", style: TextStyle(fontSize: 12)),
  //                                           value: 'Sale',
  //                                           groupValue: item.plans.isEmpty ? 'Sale' : item.plans,
  //                                           onChanged: (v) => adminPro.setProductPlanAd(item, v!),
  //                                           activeColor: blue3F9D,
  //                                           contentPadding: EdgeInsets.zero,
  //                                           dense: true,
  //                                         ),
  //                                       ),
  //                                       SizedBox(
  //                                         width: 110,
  //                                         child: RadioListTile<String>(
  //                                           title: const Text("Facility", style: TextStyle(fontSize: 12)),
  //                                           value: 'Facility',
  //                                           groupValue: item.plans.isEmpty ? 'Sale' : item.plans,
  //                                           onChanged: (v) => adminPro.setProductPlanAd(item, v!),
  //                                           activeColor: blue3F9D,
  //                                           contentPadding: EdgeInsets.zero,
  //                                           dense: true,
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           );
  //                         }).toList(),
  //                         const Divider(),
  //                       ],
  //                     );
  //                   }).toList(),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildAccessoriesSection(AdminProvider adminPro, BuildContext context) {
    final groupedProducts = <String, List<pm.ProductModel>>{};
    for (var prod in adminPro.currentProductsAd) {
      final category = prod.productCategory ?? "Accessories";
      groupedProducts.putIfAbsent(category, () => []).add(prod);
    }

    return Container(
      height: 700,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(text: "Accessories & Products", fontSize: font16, fontweight: wt600, color: blue3F9D),
              TextButton.icon(
                onPressed: () => _showAddProductDialog(adminPro, context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text("Add Product"),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (adminPro.currentProductsAd.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("No products added"),
                      ),
                    )
                  else
                    ...groupedProducts.entries.map((group) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text_Widget(
                              text: group.key,
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          ...group.value.map((pm.ProductModel item) {
                            final originalQty = adminPro.originalProductsMapAd[item.productId] ?? 0;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Product name + original qty
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: item.productName,
                                          fontSize: font13,
                                          fontweight: wt500,
                                        ),
                                        Text_Widget(
                                          text: "Original: $originalQty",
                                          fontSize: font10,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Sale + Facility steppers stacked
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      _buildLabeledStepper(
                                        label: "Sale",
                                        qty: item.salesQty,
                                        color: blue3F9D,
                                        onDecrement: () => adminPro.decrementAdProductSaleQty(item),
                                        onIncrement: () => adminPro.incrementAdProductSaleQty(item),
                                      ),
                                      item.productCategory != "Pet Bottles"?
                                      const SizedBox(height: 6):SizedBox.shrink(),
                                      item.productCategory != "Pet Bottles"?_buildLabeledStepper(
                                        label: "Facility",
                                        qty: item.facilityQty,
                                        color: blue3F9D,
                                        onDecrement: () => adminPro.decrementAdProductFacilityQty(item),
                                        onIncrement: () => adminPro.incrementAdProductFacilityQty(item),
                                      ):SizedBox.shrink(),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          const Divider(),
                        ],
                      );
                    }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledStepper({
    required String label,
    required int qty,
    required Color color,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 55,
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: color),
            textAlign: TextAlign.right,
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: onDecrement,
          borderRadius: BorderRadius.circular(20),
          child: Icon(Icons.remove_circle_outline, color: color, size: 22),
        ),
        Container(
          constraints: const BoxConstraints(minWidth: 32),
          alignment: Alignment.center,
          child: Text(
            qty.toString(),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color),
          ),
        ),
        InkWell(
          onTap: onIncrement,
          borderRadius: BorderRadius.circular(20),
          child: Icon(Icons.add_circle_outline, color: color, size: 22),
        ),
      ],
    );
  }
  Widget _buildCouponsSection(AdminProvider adminPro, BuildContext context) {
    return Container(
      height: 390,
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: "Customer Coupons",
            fontSize: font16,
            fontweight: wt600,
            color: blue3F9D,
          ),
          const SizedBox(height: 15),
          Expanded(
            child: adminPro.isLoadingCouponsAd
                ? const Center(child: CircularProgressIndicator())
                : adminPro.customerCouponsAd.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Text("No coupons found for this customer"),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: adminPro.customerCouponsAd.length,
                        separatorBuilder: (context, index) => const Divider(),
                        itemBuilder: (context, index) {
                          final couponId = adminPro.customerCouponsAd.keys.elementAt(index);
                          final coupon = adminPro.customerCouponsAd[couponId]!;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                if (coupon.imageUrl.isNotEmpty)
                                  Image.network(
                                    coupon.imageUrl,
                                    width: 40,
                                    height: 40,
                                    errorBuilder: (c, e, s) => const Icon(Icons.confirmation_num_outlined, color: blue3F9D),
                                  )
                                else
                                  const Icon(Icons.confirmation_num_outlined, color: blue3F9D, size: 40),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: coupon.name,
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: "Initial Qty: ${coupon.qty}",
                                        fontSize: font12,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text_Widget(text: "Stock: ${coupon.currentStock}", fontSize: font12, fontweight: wt600, color: blue3F9D),
                                            Text_Widget(text: "Leaf: ${coupon.totalLeaf}", fontSize: font10, color: Colors.grey),
                                          ],
                                        ),
                                        const SizedBox(width: 10),
                                        IconButton(
                                          iconSize: 24,
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: const Icon(Icons.remove_circle_outline, color: red30000),
                                          onPressed: () => adminPro.decrementCouponAd(couponId),
                                        ),
                                        const SizedBox(width: 8),
                                        IconButton(
                                          iconSize: 24,
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: const Icon(Icons.add_circle_outline, color: greenA500),
                                          onPressed: () => adminPro.incrementCouponAd(couponId),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildBuyCouponsSection(AdminProvider adminPro, BuildContext context) {
    return Container(
      height: 245,
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: "Buy Coupon books",
                fontSize: font16,
                fontweight: wt600,
                color: blue3F9D,
              ),
              if (adminPro.isLoadingAvailableCouponsAd)
                const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(strokeWidth: 2))
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: !adminPro.isLoadingAvailableCouponsAd && adminPro.availableCouponsAd.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text("No coupon books available for this region",
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: adminPro.availableCouponsAd.length,
                    itemBuilder: (context, index) {
                      final coupon = adminPro.availableCouponsAd[index];
                      final isSelected = coupon.isSelected ?? false;
                      return GestureDetector(
                        onTap: () =>
                            adminPro.toggleAvailableCouponSelectionAd(index),
                        child: Container(
                          width: 130,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: isSelected ? blue3F9D : Colors.grey.shade200,
                                width: 1.5),
                            borderRadius: BorderRadius.circular(12),
                            color: isSelected
                                ? blue3F9D.withOpacity(0.05)
                                : Colors.white,
                          ),
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (coupon.imageUrl.isNotEmpty)
                                      Image.network(coupon.imageUrl,
                                          height: 50,
                                          errorBuilder: (c, e, s) => const Icon(
                                              Icons.confirmation_num,
                                              size: 30,
                                              color: blue3F9D))
                                    else
                                      const Icon(Icons.confirmation_num,
                                          size: 30, color: blue3F9D),
                                    const SizedBox(height: 8),
                                    Text(
                                      coupon.name,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 11, fontWeight: wt600),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${coupon.price} AED",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: blue3F9D,
                                          fontWeight: wt700),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Positioned(
                                  top: 5,
                                  right: 5,
                                  child: Icon(Icons.check_circle,
                                      color: blue3F9D, size: 20),
                                )
                              else
                                const Positioned(
                                  top: 5,
                                  right: 5,
                                  child: Icon(Icons.add_circle_outline,
                                      color: Colors.grey, size: 20),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection(AdminProvider adminPro) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(text: "Summary", fontSize: font14, fontweight: wt600),
            ],
          ),
          const SizedBox(height: 10),
          // Add logic for price calculation if needed
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(text: "Total Amount", fontSize: font14, fontweight: wt500),
              Text_Widget(text: "${adminPro.totalUnifiedPriceAd.toStringAsFixed(2)} AED", fontSize: font16, fontweight: wt600, color: blue3F9D),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddProductDialog(AdminProvider adminPro, BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          final query = TextEditingController();
          return Container(
            height: MediaQuery.of(context).size.height * 0.7,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text("Add Accessory", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                TextField(
                  controller: query,
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (val) => setState(() {}),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    children: (() {
                      // Combine relevant lists for selection
                      final allSelectableProducts = [
                        ...adminPro.accessoriesList,
                        ...adminPro.petBottlesList,
                      ];
                      
                      // Group accessories by category
                      final groupedAccessories = <String, List<ProductClass>>{};
                      for (var product in allSelectableProducts) {
                        if (query.text.isNotEmpty && !product.productName.toLowerCase().contains(query.text.toLowerCase())) {
                          continue;
                        }
                        groupedAccessories.putIfAbsent(product.productCategoryName, () => []).add(product);
                      }

                      return groupedAccessories.entries.map<Widget>((group) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                              child: Text(
                                group.key,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                            ...group.value.map<Widget>((ProductClass product) {
                              return ListTile(
                                leading: Image.network(
                                  product.productImage,
                                  width: 40,
                                  height: 40,
                                  errorBuilder: (c, e, s) => const Icon(Icons.image),
                                ),
                                title: Text(product.productName, style: const TextStyle(fontSize: 14)),
                                subtitle: Text(
                                  "${product.getPriceForRegion(widget.customerData.region)?.price ?? 0.0} AED",
                                  style: const TextStyle(fontSize: 12),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.add_circle, color: blue3F9D),
                                  onPressed: () {
                                    adminPro.addExtraProductAd(product, widget.customerData);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('${product.productName} added'), duration: const Duration(seconds: 1)),
                                    );
                                  },
                                ),
                              );
                            }).toList(),
                          ],
                        );
                      }).toList();
                    })(),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }
}
