import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../../modal/modalClass.dart';
import '../homeScreen/home_screen.dart';

class InventoryOutStoremanagerWeb extends StatelessWidget {
  const InventoryOutStoremanagerWeb({super.key});

  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context1, value, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final validUnits = provider.productionUnits
              .where((unit) => unit.name != "Purchase")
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
            items: (() {
              print("------ DROPDOWN DEBUG START ------");

              print("Selected Model: ${provider.selectedUnitModel}");
              print("Selected ID: ${provider.selectedUnitModel?.id}");

              print("Total Units: ${provider.productionUnits.length}");

              var filtered = provider.productionUnits
                  .where((unit) => unit.name != "Purchase")
                  .toList();

              print(
                  "Filtered Units Count (without Purchase): ${filtered.length}");

              for (var unit in filtered) {
                print("Unit => ID: ${unit.id}, Name: ${unit.name}");
              }

              bool exists =
                  filtered.any((u) => u.id == provider.selectedUnitModel?.id);

              print("Selected exists in filtered list: $exists");

              print("------ DROPDOWN DEBUG END ------");

              return filtered.map((unit) {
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
              }).toList();
            })(),
            onChanged: (provider.productionUnits.isEmpty)
                ? null // 🔴 disables dropdown if empty
                : (UnitModel? newValue) {
                    print("---- ON CHANGE ----");
                    print("New Value: $newValue");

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
            // Show Bottles based on selectedUnit
            if (value6.selectedUnit == "Production Unit DXB" ||
                value6.selectedUnit == "Production Unit AUH" ||
                value6.selectedUnit == "Production Unit Al Ain") ...[
              BottleInputWidget(
                controller: value6.filledFiveGallonBottle,
                focusNode: value6.filledFiveGallonFocus,
                onSubmitted: (_) {
                  FocusScope.of(context)
                      .requestFocus(value6.emptyFiveGallonFocus);
                },
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: value6.fiveGallonList.isNotEmpty
                    ? value6.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                bottleType: "FILLED",
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value6.unloadedEmptyFiveGallonBottleController,
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: redDFDB,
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
                bottleType: "EMPTY",
                // productId: '',
              ),
            ] else if (value6.selectedUnit == "Bottle Manufacturing Unit") ...[
              BottleInputWidget(
                focusNode: value6.emptyFiveGallonFocus,

                controller: value6.unloadedEmptyFiveGallonBottleController,
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: value6.emptyFiveGallonList.isNotEmpty
                    ? value6.emptyFiveGallonList.first.productName
                    : 'Loading...',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
            ],

            sizedBoxHT10,

            if (value6.selectedUnit == "Scrap") ...[
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BottleInputWidget(
                    controller: value6.filledFiveGallonBottle,
                    focusNode: value6.filledFiveGallonFocus,
                    onSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(value6.emptyFiveGallonFocus);
                    },
                    backgroundColor: redD0CA,
                    bottleImagePath: 'assets/bottleFilled_Img.png',
                    quantityBoxColor: redDFDB,
                    bottleText: value6.fiveGallonList.isNotEmpty
                        ? value6.fiveGallonList.first.productName
                        : 'loading.....',
                    packageImagePath: 'assets/icons/package-received.png',
                    bottleType: "FILLED",
                  ),
                  sizedBoxHT10,
                  BottleInputWidget(
                    controller: value6.unloadedEmptyFiveGallonBottleController,
                    focusNode: value6.emptyFiveGallonFocus,
                    onSubmitted: (_) {
                      if (value6.productFocusNodes.isNotEmpty) {
                        FocusScope.of(context)
                            .requestFocus(value6.productFocusNodes.first);
                      }
                    },
                    backgroundColor: redD0CA,
                    bottleImagePath: 'assets/bottleEmpty_Img.png',
                    quantityBoxColor: redDFDB,
                    bottleText: value6.emptyFiveGallonList.isNotEmpty
                        ? value6.emptyFiveGallonList.first.productName
                        : 'Loading...',
                    packageImagePath: 'assets/icons/package-received.png',
                    bottleType: "EMPTY",
                    // productId: '',
                  ),
                  sizedBoxHT10,
                  sizedBoxHT10,
                  DamageBottleInputWidget(
                    controller: value6.scrapDamageController,
                    focusNode: value6.scrapDamageFocus,
                    backgroundColor: redD0CA,
                    quantityBoxColor: redDFDB,
                    packageImagePath: 'assets/icons/package-received.png',
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                    onChanged: (val) {
                      int typed = int.tryParse(val) ?? 0;
                      int totalDamaged =
                          value6.fiveGallonData['damageRemaining'] ?? 0;

                      if (totalDamaged == 0) {
                        value6.scrapDamageController.clear();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("No damage bottles available"),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }

                      if (typed > totalDamaged) {
                        value6.scrapDamageController.text =
                            totalDamaged.toString();
                        value6.scrapDamageController.selection =
                            TextSelection.collapsed(
                          offset: value6.scrapDamageController.text.length,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text("Maximum damage bottles is $totalDamaged"),
                            backgroundColor: Colors.orange,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                        return;
                      }
                    },
                  ),
                ],
              ),
            ],

            sizedBoxHT10,

            if (value6.selectedUnit != "Bottle Manufacturing Unit") ...[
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

                final filteredProducts = value2.inventoryProducts
                    .where((product) =>
                        !fiveGallonProductIds.contains(product.productId) &&
                        product.productCategoryName !=
                            "Five Gallon Filled Damage Bottle")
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
                        productColor: redD0CA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath: 'assets/icons/package-received.png',
                        controller: value2.quantityControllers[item.productId],
                        productId: item.productId,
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
                  }
                  // // Check if remarks is empty
                  // else if (value6.remarckController.text.isEmpty) {
                  //   errorMessage = 'Please enter Remarks';
                  // }
                  // Check if at least one relevant field has a value
                  else {
                    bool hasAtLeastOneValue = false;

                    // Check fields based on selectedUnit
                    if (value6.selectedUnit == "Production Unit DXB" ||
                        value6.selectedUnit == "Production Unit AUH" ||
                        value6.selectedUnit == "Production Unit Al Ain") {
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
                    } else if (value6.selectedUnit == "Scrap") {
                      if (value6.filledFiveGallonBottle.text.isNotEmpty ||
                          value6.unloadedEmptyFiveGallonBottleController.text
                              .isNotEmpty ||
                          value6.scrapDamageController.text.isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    }
                    for (var controller in value6.quantityControllers.values) {
                      if (controller.text.isNotEmpty) {
                        hasAtLeastOneValue = true;
                        break;
                      }
                    }

                    if (!hasAtLeastOneValue) {
                      errorMessage = 'Please enter at least one field value ';
                    }
                  }

                  // If there's an error, show a SnackBar and prevent submission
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
                            if (value6.selectedUnit == "Scrap") {
                              await Provider.of<StoreManagerWebProvider>(
                                  context,
                                  listen: false)
                                  .inventoryOut(context);
                              if (value6.scrapDamageController.text
                                  .trim()
                                  .isNotEmpty) {
                                await Provider.of<StoreManagerWebProvider>(
                                    context,
                                    listen: false)
                                    .addScrapDamage(context);
                              }
                            } else if (value6.scrapDamageController.text
                                .trim()
                                .isNotEmpty) {
                              await Provider.of<StoreManagerWebProvider>(
                                  context,
                                  listen: false)
                                  .addScrapDamage(context);
                            } else if (value6.selectedUnit ==
                                "Bottle Manufacturing Unit") {
                              await Provider.of<StoreManagerWebProvider>(
                                  context,
                                  listen: false)
                                  .inventoryOut(context);
                            } else {
                              await Provider.of<StoreManagerWebProvider>(
                                  context,
                                  listen: false)
                                  .inventoryOut(context);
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

                            Navigator.pop(context);
                            callNextReplacement(
                                HomeScreenForStoreManagerWeb(
                                  regionId: mangerRegionId,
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
                  'Inventory To',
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
                ? Center(child: CircularProgressIndicator())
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
  final String? bottleType;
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
    this.bottleType,
    this.focusNode,
    this.nextFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<StoreManagerWebProvider>(context, listen: false);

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
                      onChanged: (value) {
                        if (onChanged != null) {
                          onChanged!(value);
                        }

                        if (value.isNotEmpty && value.trim().isNotEmpty) {
                          if (bottleType != null) {
                            provider.checkBottleStockRealTime(
                                bottleType!, value, context);
                          } else if (productId != null) {
                            provider.checkProductStockRealTime(
                                productId!, bottleText, value, context);
                          }
                        }
                      },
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

class ProductsWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color quantityBoxColor;
  final Color productColor;
  final String bottleText;
  final String packageImagePath;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final double? imageScale;
  final IconData iconData;
  final String? productId;
  final String? bottleType;
  final FocusNode? focusNode;
  final int? fieldIndex;
  final Function(String)? onSubmitted;
  const ProductsWidget({
    super.key,
    required this.backgroundColor,
    required this.quantityBoxColor,
    required this.productColor,
    required this.bottleText,
    required this.packageImagePath,
    this.quantityHint = 'Quantity',
    this.controller,
    this.onChanged,
    this.imageScale = 4.0,
    required this.iconData,
    this.productId,
    this.bottleType,
    this.focusNode,
    this.fieldIndex,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<StoreManagerWebProvider>(context, listen: false);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: blue8ED0),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: productColor,
                  radius: 15,
                  child: Icon(iconData, size: 20),
                ),
                const SizedBox(width: 10),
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
                      onTap: () {
                        print('Manual tap on field index: $fieldIndex');

                        if (fieldIndex != null) {
                          final provider = Provider.of<StoreManagerWebProvider>(
                              context,
                              listen: false);
                          provider.setFocusToIndex(fieldIndex!);
                        }
                      },
                      onSubmitted: onSubmitted,
                      onChanged: (value) {
                        if (onChanged != null) {
                          onChanged!(value);
                        }

                        if (value.isNotEmpty && value.trim().isNotEmpty) {
                          if (bottleType != null) {
                            provider.checkBottleStockRealTime(
                                bottleType!, value, context);
                          } else if (productId != null) {
                            provider.checkProductStockRealTime(
                                productId!, bottleText, value, context);
                          }
                        }
                      },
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

class DamageBottleInputWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color quantityBoxColor;
  final String packageImagePath;
  final TextEditingController controller;
  final FocusNode focusNode;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;

  const DamageBottleInputWidget({
    super.key,
    required this.backgroundColor,
    required this.quantityBoxColor,
    required this.packageImagePath,
    required this.controller,
    required this.focusNode,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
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
                  'assets/bottleDamage_Img.png',
                  scale: 4,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error),
                ),
                const SizedBox(width: 5),
                const Expanded(
                  child: Text(
                    "Damage Bottles",
                    style: TextStyle(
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
              children: [
                Image.asset(
                  packageImagePath,
                  scale: 4,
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
                      textInputAction: TextInputAction.done,
                      onSubmitted: (value) {
                        if (onSubmitted != null) {
                          onSubmitted!(value);
                        } else {
                          FocusScope.of(context).unfocus();
                        }
                      },
                      onChanged: onChanged,
                      decoration: InputDecoration(
                        hintText: 'Quantity',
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
