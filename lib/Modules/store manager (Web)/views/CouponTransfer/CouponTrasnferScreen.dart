

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/couponModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import 'coupon_transfer_report_screen.dart';





class CouponTransferScreen extends StatelessWidget {
  final String regionId;
  const CouponTransferScreen({super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (ctx, provider, child) {
        return Scaffold (
          backgroundColor: whiteFFFF,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                          Row(crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded( flex: 3,
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Select Cashier',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    const CashierSelectionWidget(),
                                  ],
                                ),
                              ),
                              SizedBox(width: 20,),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () async {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                    final localPrefs = await SharedPreferences.getInstance();
                                    final savedRegionId = localPrefs.getString('staffRegionId');
                                    await provider.fetchCoupons(savedRegionId!);
                                    print(savedRegionId);
                                    print("ffffffffffffffffffff");
                                    provider.reportStartDate = DateTime.now();
                                    provider.reportEndDate = DateTime.now();
                                    provider.selectedReportCoupon = 'All';
                                    await provider.fetchCouponTransferReport( savedRegionId!);
                                    Navigator.pop(context);
                                    callNext(
                                       CouponTransferReportScreen(
                                        regionId:savedRegionId,
                                      ),
                                      context,
                                    );
                                  },
                                  child: Container(
                                    height: 45,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF3F51B5),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        'Report',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                      //     Row(
                      //       children: [
                      //         GestureDetector(
                      //           onTap: () {
                      //
                      //           },
                      //           child: Consumer<StoreManagerWebProvider>(
                      //               builder: (context, provider, child) {
                      //               return Container(
                      //                 width: 44,
                      //                 height: 44,
                      //                 decoration: BoxDecoration(
                      //                   color: Colors.white,
                      //                   borderRadius: BorderRadius.circular(8),
                      //                   boxShadow: [
                      //                     BoxShadow(
                      //                       color:
                      //                       Colors.black.withOpacity(0.2),
                      //                       offset: Offset(0, 4),
                      //                       blurRadius: 8,
                      //                       spreadRadius: 0,
                      //                     ),
                      //                   ],
                      //                 ),
                      //                 child: Center(
                      //                     child:
                      //                     // cashierPro.isLoading
                      //                     //     ? const Padding(
                      //                     //   padding: EdgeInsets.all(8.0),
                      //                     //   child:
                      //                     //   CircularProgressIndicator(
                      //                     //     strokeWidth: 2,
                      //                     //   ),
                      //                     // )
                      //                     //     :
                      //                     Image.asset(
                      //                       "assets/images/vscode-icons_file-type-pdf2.png",
                      //                       scale: 4,
                      //                     )),
                      //               );
                      //             }
                      //           ),
                      //         ),
                      //         const SizedBox(width: 15,),
                      //         GestureDetector(
                      //           onTap: () {
                      //
                      //           },
                      //           child: Consumer<StoreManagerWebProvider>(
                      //               builder: (context, provider, child) {
                      //               return Container(
                      //                 width: 44,
                      //                 height: 44,
                      //                 decoration: BoxDecoration(
                      //                   color: Colors.white,
                      //                   borderRadius: BorderRadius.circular(8),
                      //                   boxShadow: [
                      //                     BoxShadow(
                      //                       color:
                      //                       Colors.black.withOpacity(0.2),
                      //                       offset: Offset(0, 4),
                      //                       blurRadius: 8,
                      //                       spreadRadius: 0,
                      //                     ),
                      //                   ],
                      //                 ),
                      //                 child:
                      //                 Center(
                      //                     child:
                      //                     // cashierPro.isExcelLoading
                      //                     //     ? const Padding(
                      //                     //   padding: EdgeInsets.all(8.0),
                      //                     //   child:
                      //                     //   CircularProgressIndicator(
                      //                     //     strokeWidth: 2,
                      //                     //   ),
                      //                     // )
                      //                     //     :
                      //                     Image.asset(
                      //                       "assets/images/vscode-icons_file-type-excel.png",
                      //                       scale: 4,
                      //                     )),
                      //               );
                      //             }
                      //           ),
                      //         )
                      //       ],
                      //     ),
                      //   ],
                      // ),

                      provider.selectedCashier != null?
                      const SizedBox(height: 12):const SizedBox(),
                      provider.selectedCashier != null?Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.inventory_2_outlined, size: 18, color: Colors.blue.shade700),
                                SizedBox(width: 6),
                                Text(
                                  'In-Hand Coupons',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),

                            provider.isFetchingStaffCoupons
                                ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            )
                                : provider.selectedStaffCoupons.isEmpty
                                ? Text(
                              'No coupons available',
                              style: TextStyle(color: Colors.grey, fontSize: 13),
                            )
                                : Column(
                              children: provider.selectedStaffCoupons.map((coupon) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          coupon['name'],
                                          style: TextStyle(fontSize: 13, color: Colors.black87),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.green.shade100,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          '${coupon['stock']}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green.shade700,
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
                      ):const SizedBox(),
                      const SizedBox(height: 20),

                      const Text(
                        'Coupons',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: black1111,
                        ),
                      ),
                      const SizedBox(height: 10),
                      provider.isFetchingCoupons
                          ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(40.0),
                          child: Column(
                            children: [
                              CircularProgressIndicator(
                                color: blue3F9D,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Loading coupons...',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: grey5454,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          :
                      provider.couponTransferList.isEmpty
                          ? const Padding(
                        padding: EdgeInsets.all(10),
                        child: Text('No Coupons Available'),
                      )
                          : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.couponTransferList.length,
                        itemBuilder: (context, index) {
                          final coupon = provider.couponTransferList[index];

                          final focusNode = provider.getCouponFocusNode(index);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child:ProductsWidget(
                              controller: provider.couponQuantityControllers[coupon.couponId],
                              iconData: Icons.arrow_upward_outlined,
                              productColor: greenFFBA,
                              backgroundColor: Colors.white,
                              quantityBoxColor: whiteF7F7,
                              bottleText: coupon.name,
                              packageImagePath: 'assets/icons/package-received.png',
                              productId: coupon.couponId,

                              focusNode: focusNode,
                              fieldIndex: index,
                              onSubmitted: (_) =>
                                  provider.handleCouponEnterKey(fieldIndex: index),

                              onChanged: (value) {
                                if (value.isNotEmpty && value.trim().isNotEmpty) {
                                  provider.checkCouponStockRealTime(
                                    coupon.couponId,
                                    coupon.name,
                                    value,
                                    context,
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [

                          Expanded(
                            child: ElevatedButton(
                              onPressed: provider.isValidating || provider.isCouponTransferSubmitting
                                  ? null
                                  : () async {
                                if (provider.selectedCashier == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please select a cashier"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                bool hasAtLeastOneCoupon = false;
                                for (var controller in provider.couponQuantityControllers.values) {
                                  if (controller.text.isNotEmpty && controller.text.trim().isNotEmpty) {
                                    hasAtLeastOneCoupon = true;
                                    break;
                                  }
                                }

                                if (!hasAtLeastOneCoupon) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please enter at least one coupon quantity"),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                  return;
                                }

                                bool isValid = await provider.validateCouponStocksBeforeSubmit(context);
                                if (!isValid) {
                                  return;
                                }

                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertBox_ProcessCompletedStoreMnager(
                                      fromStoreManagerInventory: false,
                                      fromStoreManagerStockTransfer: false,
                                      stockTransferScreenForDriver: false,
                                      stockTransfer3ForStoreOperator: false,
                                      stockTransferScreenForSalesExecutive: false,
                                      stockTransferScreenForStoreManagerWeb: false,
                                      stockInventoryTransferScreenForStoreManagerWeb: true,
                                      onConfirm: () async {

                                        Navigator.pop(context);

                                        try {
                                          provider.setCouponTransferSubmitting(true);
                                          await provider.submitCouponTransfer(context);
                                          provider.setCouponTransferSubmitting(false);

                                        } catch (e) {
                                          print("Error in coupon transfer onConfirm: $e");
                                          provider.setCouponTransferSubmitting(false);
                                        }
                                      },
                                      onCancel: () {
                                        Navigator.pop(context);
                                      },
                                    );
                                  },
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: blue3F9D,
                                padding: const EdgeInsets.symmetric(vertical: 15),
                              ),
                              child: provider.isValidating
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
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              if (provider.isCouponTransferSubmitting)
                Container(
                  color: Colors.transparent,
                  child: const Center(
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              color: blue3F9D,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Processing coupon transfer...',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}


class CashierSelectionWidget extends StatelessWidget {
  const CashierSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        return Autocomplete<CashierModel>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (provider.cashierList.isEmpty) {
              return const Iterable<CashierModel>.empty();
            }
            return provider.cashierList.where((CashierModel cashier) =>
                cashier.staffName.toLowerCase().contains(textEditingValue.text.toLowerCase()));
          },
          displayStringForOption: (CashierModel option) => option.staffName,

          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  border: InputBorder.none,
                  hintText: "Select Cashier",
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  suffixIcon: InkWell(
                    onTap: (){
                      if(provider.selectedCashier != null)
                        {
                          controller.clear();
                          provider.clearCashierSelection();
                          FocusScope.of(context).unfocus();
                        }
                    },
                    child: Icon(
                      provider.selectedCashier == null
                          ? Icons.keyboard_arrow_down
                          : Icons.close,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            );
          },

          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4.0,
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                child: Container(
                  width: MediaQuery.of(context).size.width - 32,
                  constraints: const BoxConstraints(maxHeight: 250),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final CashierModel option = options.elementAt(index);
                      return InkWell(
                        onTap: () => onSelected(option),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.grey.shade100),
                            ),
                          ),
                          child: Text(
                            option.staffName,
                            style: const TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
          onSelected: (CashierModel selection) {
            provider.selectedCashier = selection;
            provider.notifyListeners();
            provider.fetchSelectedStaffCoupons(selection.staffId);
            FocusScope.of(context).unfocus();
          },
        );
      },
    );
  }
}

