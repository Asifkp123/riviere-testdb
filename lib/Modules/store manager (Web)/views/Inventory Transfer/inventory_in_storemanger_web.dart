import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../../modal/modalClass.dart';
import '../homeScreen/home_screen.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import 'barcode_scanner_test_page.dart';
import 'expandable_coupon_inventory_card.dart';

class InventoryInStoreMangerWeb extends StatelessWidget {
  const InventoryInStoreMangerWeb({super.key});

  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context1, value, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final validUnits = provider.productionUnits
              .where((unit) => unit.name != "Scrap")
              .toList();
          final isValid =
              validUnits.any((u) => u.name == provider.selectedUnit);
          if (!isValid && provider.selectedUnit != null) {
            provider.clearSelectedUnit();
          }
        });
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.grey.shade100,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButtonHideUnderline(
              child: DropdownButton<UnitModel>(
            value: provider.productionUnits
                    .any((u) => u.id == provider.selectedUnitModel?.id)
                ? provider.selectedUnitModel
                : null,
            isExpanded: true,
            hint: Text(
              "Select",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            items: provider.productionUnits
                .where((unit) => unit.name != "Scrap")
                .map((unit) {
                  return DropdownMenuItem<UnitModel>(
                    value: unit,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      child: Text(
                        unit.name,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                }).toList(),
            onChanged: (provider.productionUnits.isEmpty)
                ? null // 🔴 This will disable dropdown
                : (UnitModel? newValue) {
                    print("Dropdown Changed: $newValue");

                    if (newValue != null) {
                      print("Selected Name: ${newValue.name}");
                      print("Selected ID: ${newValue.id}");

                      provider.setSelectedUnit(newValue.name);
                      provider.setSelectedUnitId(newValue.id);
                    }
                  },
            dropdownColor: Colors.white,
          )),
        );
      },
    );
  }

  Widget _buildInventoryItems(
      BuildContext context, StoreManagerWebProvider provider) {
    if (provider.selectedUnit == null) {
      return const SizedBox.shrink();
    }

    return Consumer<StoreManagerWebProvider>(
      builder: (context6, value6, child) {
        return Column(
          children: [
            if (value6.selectedUnit == "Production Unit DXB" ||
                value6.selectedUnit == "Production Unit AUH" ||
                value6.selectedUnit == "Production Unit Al Ain" ||
                value6.selectedUnit == "Production Unit Awafi"
            ) ...[
              BottleInputWidget(
                focusNode: value6.filledFiveGallonFocus,
                onSubmitted: (_) {
                  FocusScope.of(context)
                      .requestFocus(value6.emptyFiveGallonFocus);
                },
                controller: value6.filledFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: value6.fiveGallonList.isNotEmpty
                    ? value6.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                // productId:value6.fiveGallonList.first.productId  ,
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value6.unloadedEmptyFiveGallonBottleController,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                focusNode: value6.emptyFiveGallonFocus,
                onSubmitted: (_) {
                  if (value6.productFocusNodes.isNotEmpty) {
                    FocusScope.of(context)
                        .requestFocus(value6.productFocusNodes.first);
                  }
                },
                bottleText: value6.emptyFiveGallonList.isNotEmpty
                    ? value6.emptyFiveGallonList.first.productName
                    : 'Loading...',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
            ] else if (value6.selectedUnit == "Bottle Manufacturing Unit") ...[
              BottleInputWidget(
                focusNode: value6.emptyFiveGallonFocus,

                controller: value6.unloadedEmptyFiveGallonBottleController,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: value6.emptyFiveGallonList.isNotEmpty
                    ? value6.emptyFiveGallonList.first.productName
                    : 'Loading...',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
            ],

            sizedBoxHT10,

            if (value6.selectedUnit == "Purchase") ...[
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 15.0),
                    child: Text(
                      "Purchased From",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: grey5454,
                      ),
                    ),
                  ),
                  sizedBoxHT8,
                  Container(
                    decoration: BoxDecoration(
                      // border: Border.all(color:grey5454)
                      color: grey5454.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: DropdownButtonFormField<String>(
                      value: value6.noonElectronics.text.isNotEmpty
                          ? value6.noonElectronics.text
                          : null,
                      items: value6.vendorsNameList.map((String vendorName) {
                        return DropdownMenuItem<String>(
                          value: vendorName,
                          child: Text(
                            vendorName,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          value6.noonElectronics.text = newValue;
                        }
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                        hintText: 'Select Vendor',
                        hintStyle: TextStyle(
                          color: grey5454,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                        contentPadding:
                            EdgeInsets.only(left: 10, top: 0, bottom: 0),
                      ),
                    ),
                  ),
                  sizedBoxHT8,
                  if (value6.selectedUnit == "Purchase") ...[
                    BottleInputWidget(
                      focusNode: value6.filledFiveGallonFocus,
                      onSubmitted: (_) {
                        FocusScope.of(context)
                            .requestFocus(value6.emptyFiveGallonFocus);
                      },
                      controller: value6.filledFiveGallonBottle,
                      backgroundColor: greenFFBA,
                      bottleImagePath: 'assets/bottleFilled_Img.png',
                      quantityBoxColor: greenFFD9,
                      bottleText: value6.fiveGallonList.isNotEmpty
                          ? value6.fiveGallonList.first.productName
                          : 'loading.....',
                      packageImagePath: 'assets/icons/package-received.png',
                      // productId:value6.fiveGallonList.first.productId  ,
                    ),
                  ],
                  sizedBoxHT10,
                  Text_Widget(
                      text: 'Accessories',
                      fontSize: font14,
                      fontweight: FontWeight.w400),
                  sizedBoxHT5,
                  Consumer<StoreManagerWebProvider>(
                      builder: (context2, value2, child) {
                    Set<String> fiveGallonProductIds = value2.fiveGallonList
                        .map((product) => product.productId)
                        .toSet();
                    final filteredProducts = value2.inventoryProducts
                        .where((product) =>
                            !fiveGallonProductIds.contains(product.productId) &&
                            (product.productCategoryName == "Accessories" ||
                                product.productCategoryName == "Pet Bottles" ||
                                (product.productCategoryName == "Others" &&
                                    product.productName.trim() ==
                                        "Tissue (5pcs)")) &&
                            !product.productName
                                .trim()
                                .toLowerCase()
                                .startsWith("used") &&
                            product.productName.trim() !=
                                "Damaged Hot and Cool Dispenser" &&
                            product.productName.trim() !=
                                "Serviced Hot and Cool Dispenser")
                        .toList();
                    int accessoryCount = filteredProducts.length;
                    int couponCount = value2.regionCoupons.length;

                    if (value2.focusNodes.length !=
                        accessoryCount + couponCount) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        value2.initializeCombinedFocus(
                            accessoryCount, couponCount);
                      });
                    }
                    return ListView.builder(
                      itemCount: filteredProducts.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = filteredProducts[index];
                        final focusIndex = index;
                        // ✅ ENSURE CONTROLLER EXISTS
                        value2.quantityControllers.putIfAbsent(
                          item.productId,
                          () => TextEditingController(),
                        );

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            iconData: Icons.arrow_downward_sharp,
                            productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: item.productName,
                            packageImagePath:
                                'assets/icons/package-received.png',
                            controller:
                                value2.quantityControllers[item.productId],
                            focusNode: value2.getFocusNode(focusIndex),
                            fieldIndex: focusIndex,
                            onSubmitted: (_) =>
                                value2.handleEnterKey(fieldIndex: focusIndex),
                          ),
                        );
                      },
                    );
                  }),
                  sizedBoxHT20,
                  Text_Widget(
                    text: 'Spare Parts',
                    fontSize: font14,
                    fontweight: FontWeight.w400,
                  ),
                  sizedBoxHT5,
                  Consumer<StoreManagerWebProvider>(
                    builder: (context, value, child) {
                      final spareProducts = value.inventoryProducts
                          .where((product) =>
                              product.productCategoryName == "Spare Parts")
                          .toList();

                      return ListView.builder(
                        itemCount: spareProducts.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final item = spareProducts[index];

                          value.quantityControllers.putIfAbsent(
                            item.productId,
                            () => TextEditingController(),
                          );

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: ProductsWidget(
                              iconData: Icons.arrow_downward_sharp,
                              productColor: greenFFBA,
                              backgroundColor: Colors.white,
                              quantityBoxColor: whiteF7F7,
                              bottleText: item.productName,
                              packageImagePath:
                                  'assets/icons/package-received.png',
                              controller:
                                  value.quantityControllers[item.productId],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: 'Coupons',
                          fontSize: font14,
                          fontweight: FontWeight.w400),
                      Consumer<StoreManagerWebProvider>(
                        builder: (context, prov, _) {
                          if (prov.regionCoupons.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return InkWell(
                            onTap: () {
                              prov.toggleExpandAllCoupons();
                            },
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: prov.expandAllCoupons
                                    ? blue3F9D.withOpacity(0.12)
                                    : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: prov.expandAllCoupons
                                      ? blue3F9D
                                      : Colors.grey.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    prov.expandAllCoupons
                                        ? Icons.unfold_less
                                        : Icons.unfold_more,
                                    size: 15,
                                    color: prov.expandAllCoupons
                                        ? blue3F9D
                                        : Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    prov.expandAllCoupons
                                        ? 'Collapse All Ranges'
                                        : 'Expand All Ranges',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: prov.expandAllCoupons
                                          ? blue3F9D
                                          : Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Consumer<StoreManagerWebProvider>(
                    builder: (context3, value3, child) {
                      if (value3.regionCoupons.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            'No coupons available for this region',
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }
                      final accessoryCount = provider.inventoryProducts.length;
                      return ListView.builder(
                        itemCount: value3.regionCoupons.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final coupon = value3.regionCoupons[index];
                          final startFocus =
                              value3.getCouponStartFocusNode(coupon.couponId);
                          final endFocus =
                              value3.getCouponEndFocusNode(coupon.couponId);

                          FocusNode? nextFocusNode;
                          String? nextCouponId;
                          if (index + 1 < value3.regionCoupons.length) {
                            final nextCoupon = value3.regionCoupons[index + 1];
                            nextCouponId = nextCoupon.couponId;
                            nextFocusNode = value3.getCouponStartFocusNode(
                                nextCoupon.couponId);
                          }

                          Set<String> fiveGallonProductIds = value3
                              .fiveGallonList
                              .map((product) => product.productId)
                              .toSet();

                          final filteredProducts = value3.inventoryProducts
                              .where((product) =>
                                  !fiveGallonProductIds
                                      .contains(product.productId) &&
                                  (product.productCategoryName ==
                                          "Accessories" ||
                                      product.productCategoryName ==
                                          "Pet Bottles" ||
                                      (product.productCategoryName ==
                                              "Others" &&
                                          product.productName.trim() ==
                                              "Tissue (5pcs)")) &&
                                  !product.productName
                                      .trim()
                                      .toLowerCase()
                                      .startsWith("used") &&
                                  product.productName.trim() !=
                                      "Damaged Hot and Cool Dispenser" &&
                                  product.productName.trim() !=
                                      "Serviced Hot and Cool Dispenser")
                              .toList();

                          int accessoryCount = filteredProducts.length;

                          final focusIndex = accessoryCount + index;
                          return ExpandableCouponInventoryCard(
                            coupon: coupon,
                            focusIndex: focusIndex,
                            startFocusNode: startFocus,
                            endFocusNode: endFocus,
                            nextFocusNode: nextFocusNode,
                            nextCouponId: nextCouponId,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],

            sizedBoxHT10,

            if (value6.selectedUnit != "Purchase" &&
                value6.selectedUnit != "Bottle Manufacturing Unit") ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                      text: 'Products',
                      fontSize: font14,
                      fontweight: FontWeight.w400),
                ],
              ),
              sizedBoxHT10,
              Consumer<StoreManagerWebProvider>(
                  builder: (context2, value2, child) {
                Set<String> fiveGallonProductIds = value2.fiveGallonList
                    .map((product) => product.productId)
                    .toSet();

                // final filteredProducts = value2.inventoryProducts
                //     .where((product) =>
                //         !fiveGallonProductIds.contains(product.productId) &&
                //             product.productCategoryName != "Five Gallon Filled Damage Bottle" &&
                //         product.productCategoryName != "Empty Gallon Damage Bottle"
                //         &&(product.productName != "Filled Five Gallon Bottle" && product.productName != "Empty Five Gallon Bottle")).toList();
                final filteredProducts = value2.inventoryProducts
                    .where((product) =>
                        !fiveGallonProductIds.contains(product.productId) &&
                        product.productCategoryName !=
                            "Five Gallon Filled Damage Bottle" &&
                        product.productCategoryName !=
                            "Empty Gallon Damage Bottle" &&
                        (product.productName != "Filled Five Gallon Bottle" &&
                            product.productName != "Empty Five Gallon Bottle"))
                    .toList();
                if (value2.productFocusNodes.length !=
                    filteredProducts.length) {
                  value2.initializeProductFocus(filteredProducts.length);
                }
                if (filteredProducts.isEmpty) {
                  return const SizedBox();
                }

                return ListView.builder(
                  itemCount: filteredProducts.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = filteredProducts[index];
                    FocusNode? nextFocusNode;

                    if (index < value2.productFocusNodes.length - 1) {
                      nextFocusNode = value2.productFocusNodes[index + 1];
                    } else {
                      nextFocusNode = null; // Last field
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProductsWidget(
                        focusNode: value2.productFocusNodes[index],
                        iconData: Icons.arrow_downward_sharp,
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath: 'assets/icons/package-received.png',
                        controller: value2.quantityControllers[item.productId],
                        onSubmitted: (_) {
                          if (nextFocusNode != null) {
                            FocusScope.of(context).requestFocus(nextFocusNode);
                          } else {
                            FocusScope.of(context).unfocus();
                          }
                        },
                      ),
                    );
                  },
                );
              }),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                      text: 'Coupons',
                      fontSize: font14,
                      fontweight: FontWeight.w400),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BarcodeScannerTestPage(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.purple.shade200),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.qr_code_scanner, size: 14, color: Colors.purple.shade700),
                          const SizedBox(width: 6),
                          Text(
                            "Test USB Scanner",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.purple.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT5,
              Consumer<StoreManagerWebProvider>(
                builder: (context3, value3, child) {
                  if (value3.regionCoupons.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'No coupons available for this region',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }
                  final accessoryCount = provider.inventoryProducts.length;
                  return ListView.builder(
                    itemCount: value3.regionCoupons.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final coupon = value3.regionCoupons[index];
                      Set<String> fiveGallonProductIds = value3.fiveGallonList
                          .map((product) => product.productId)
                          .toSet();

                      final filteredProducts = value3.inventoryProducts
                          .where((product) =>
                              !fiveGallonProductIds
                                  .contains(product.productId) &&
                              (product.productCategoryName == "Accessories" ||
                                  product.productCategoryName ==
                                      "Pet Bottles" ||
                                  (product.productCategoryName == "Others" &&
                                      product.productName.trim() ==
                                          "Tissue (5pcs)")) &&
                              !product.productName
                                  .trim()
                                  .toLowerCase()
                                  .startsWith("used") &&
                              product.productName.trim() !=
                                  "Damaged Hot and Cool Dispenser" &&
                              product.productName.trim() !=
                                  "Serviced Hot and Cool Dispenser")
                          .toList();

                      int accessoryCount = filteredProducts.length;

                      final focusIndex = accessoryCount + index;
                      return ExpandableCouponInventoryCard(
                        coupon: coupon,
                        focusIndex: focusIndex,
                      );
                    },
                  );
                },
              ),
            ],

            sizedBoxHT10,

            // Remarks Field
            Consumer<StoreManagerWebProvider>(
              builder: (context5, value5, child) {
                return TextFormField_Widget(
                  controller: value5.remarckController,
                  title: "Remarks",
                  titleColor: grey9B9B,
                  borderColor: greyEBEB,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                );
              },
            ),

            sizedBoxHT20,

            // Submit Button
            SizedBox(
              height: 50,
              width: double.infinity,
              child: PrimaryButton_Widget(
                text: 'Submit',
                fontSize: font14,
                onPressed: () async {
                  String? errorMessage;

                  // Check if selectedUnit is null
                  if (value6.selectedUnit == null) {
                    errorMessage = 'Please select an Inventory From option';
                  } else {
                    bool hasAtLeastOneValue = false;
                    if (value6.selectedUnit == "Production Unit DXB" ||
                        value6.selectedUnit == "Production Unit AUH" ||
                        value6.selectedUnit == "Production Unit Al Ain" ||
                        value6.selectedUnit == "Production Unit Awafi"
                    ) {
                      if (value6.filledFiveGallonBottle.text.isNotEmpty ||
                          value6.unloadedEmptyFiveGallonBottleController.text
                              .isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    } else if (value6.selectedUnit ==
                        "Bottle Manufacturing Unit") {
                      if (value6.unloadedEmptyFiveGallonBottleController.text
                          .isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    } else if (value6.selectedUnit == "Purchase") {
                      for (var controller
                          in value6.quantityControllers.values) {
                        if (value6.filledFiveGallonBottle.text.isNotEmpty ||
                            controller.text.isNotEmpty) {
                          hasAtLeastOneValue = true;
                          break;
                        }
                      }
                      if (!hasAtLeastOneValue) {
                        for (var controller
                            in value6.couponQuantityControllers.values) {
                          if (controller.text.isNotEmpty) {
                            hasAtLeastOneValue = true;
                            break;
                          }
                        }
                      }
                      if (hasAtLeastOneValue &&
                          value6.noonElectronics.text.isEmpty) {
                        errorMessage = 'Please enter Purchased From field';
                      } else if (!hasAtLeastOneValue) {
                        errorMessage = 'Please enter at least one field value';
                      }
                    }

                    if (value6.selectedUnit != "Purchase") {
                      for (var controller
                          in value6.quantityControllers.values) {
                        if (controller.text.isNotEmpty) {
                          hasAtLeastOneValue = true;
                          break;
                        }
                      }
                      if (!hasAtLeastOneValue) {
                        for (var controller
                            in value6.couponQuantityControllers.values) {
                          if (controller.text.isNotEmpty) {
                            hasAtLeastOneValue = true;
                            break;
                          }
                        }
                      }
                      if (!hasAtLeastOneValue) {
                        errorMessage = 'Please enter at least one field value';
                      }
                    }
                  }
                  if (errorMessage != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(errorMessage),
                        backgroundColor: Colors.red,
                      ),
                    );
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
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();

                          String? mangerRegionId =
                              prefs.getString('staffRegionId');

                          try {
                            if (value6.selectedUnit == "Purchase") {
                              await Provider.of<StoreManagerWebProvider>(
                                      context,
                                      listen: false)
                                  .addInventory(context);
                            } else if (value6.selectedUnit ==
                                "Bottle Manufacturing Unit") {
                              await Provider.of<StoreManagerWebProvider>(
                                      context,
                                      listen: false)
                                  .addInventory(context);
                            } else {
                              await Provider.of<StoreManagerWebProvider>(
                                      context,
                                      listen: false)
                                  .addInventory(context);
                            }

                            final provider =
                                Provider.of<StoreManagerWebProvider>(context,
                                    listen: false);

                            provider.filledFiveGallonBottle.clear();
                            provider.emptyFiveGallonBottle.clear();
                            provider.unloadedEmptyFiveGallonBottleController
                                .clear();
                            provider.noonElectronics.clear();
                            provider.remarckController.clear();

                            provider.quantityControllers
                                .forEach((key, controller) {
                              controller.clear();
                            });
                            provider.couponQuantityControllers
                                .forEach((key, controller) {
                              controller.clear();
                            });

                            Navigator.pop(context);
                            callNextReplacement(
                                HomeScreenForStoreManagerWeb(
                                  regionId: mangerRegionId ?? "",
                                ),
                                context);
                          } catch (e) {
                            print("Error in onConfirm: $e");
                            Navigator.pop(context);
                          }
                        },
                        onCancel: () {
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              ),
            ),

            sizedBoxHT10,
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                spreadRadius: -0.25,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Text(
                  'Inventory From',
                  style: TextStyle(
                    fontSize: 14,
                    color: grey5454,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              sizedBoxHT10,
              _buildInventoryDropdown(context, provider),
              sizedBoxHT10,
              _buildInventoryItems(context, provider),
            ],
          ),
        );
      },
    );
  }
}

class AlertBox_ProcessCompletedStoreMnager extends StatelessWidget {
  final bool fromStoreManagerInventory;
  final bool fromStoreManagerStockTransfer;
  final bool stockTransfer3ForStoreOperator;
  final bool stockTransferScreenForDriver;
  final bool stockTransferScreenForSalesExecutive;
  final bool stockTransferScreenForStoreManagerWeb;
  final bool stockInventoryTransferScreenForStoreManagerWeb;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  AlertBox_ProcessCompletedStoreMnager({
    super.key,
    required this.fromStoreManagerInventory,
    required this.fromStoreManagerStockTransfer,
    required this.stockTransfer3ForStoreOperator,
    required this.stockTransferScreenForDriver,
    required this.stockTransferScreenForSalesExecutive,
    required this.stockTransferScreenForStoreManagerWeb,
    required this.stockInventoryTransferScreenForStoreManagerWeb,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<StoreManagerWebProvider>(
      builder: (context1, provider, child) {
        return WillPopScope(
          onWillPop: () async => !provider.isLoadingForStock,
          child: AlertDialog(
            backgroundColor:
                provider.isLoadingForStock ? Colors.transparent : whiteFFFF,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            content: provider.isLoadingForStock
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Text_Widget(
                              text: 'Process Completed',
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Text_Widget(
                              text:
                                  'Process successfully completed. Confirm to update inventory records.',
                              fontSize: font12,
                              fontweight: wt400,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT25,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Cancel Button
                          InkWell(
                            onTap: provider.isLoadingForStock ? null : onCancel,
                            child: Container(
                              height: height / 23,
                              width: width / 5,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: provider.isLoadingForStock
                                    ? greyF4F4.withOpacity(0.5)
                                    : greyF4F4,
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: "Cancel",
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: provider.isLoadingForStock
                                      ? black1111.withOpacity(0.5)
                                      : black1111,
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          // Confirm Button
                          InkWell(
                            onTap:
                                provider.isLoadingForStock ? null : onConfirm,
                            child: Container(
                              height: height / 23,
                              width: width / 5,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: provider.isLoadingForStock
                                    ? blue3F9D.withOpacity(0.5)
                                    : blue3F9D,
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: "Confirm",
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class BottleInputWidget extends StatelessWidget {
  final Color backgroundColor;
  final String bottleImagePath;
  final Color quantityBoxColor;
  final String bottleText;
  final double? bottleImgScale;
  final String packageImagePath;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final double? imageScale;
  final String? productId;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  const BottleInputWidget({
    super.key,
    required this.backgroundColor,
    required this.bottleImagePath,
    required this.quantityBoxColor,
    required this.bottleText,
    required this.packageImagePath,
    this.quantityHint = 'Quantity',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.imageScale = 4.0,
    this.bottleImgScale = 4.0,
    this.productId,
    this.focusNode,
    this.nextFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DbProviderForStoreOperator>(context, listen: false);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Image.asset(
                  bottleImagePath,
                  scale: 4,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    bottleText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: quantityBoxColor,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  packageImagePath,
                  scale: imageScale,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      textAlign: TextAlign.left,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (value) {
                        if (onSubmitted != null) {
                          onSubmitted!(value);
                        } else if (nextFocusNode != null) {
                          FocusScope.of(context).requestFocus(nextFocusNode);
                        } else {
                          FocusScope.of(context).unfocus();
                        }
                      },
                      decoration: InputDecoration(
                        hintText: quantityHint,
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
