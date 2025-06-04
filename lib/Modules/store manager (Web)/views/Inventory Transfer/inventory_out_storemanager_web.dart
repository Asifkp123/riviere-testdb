import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../homeScreen/home_screen.dart';

class InventoryOutStoremanagerWeb extends StatelessWidget {
  const InventoryOutStoremanagerWeb({super.key});

  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerProvider provider) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteF5F5,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: provider.selectedUnit,
          isExpanded: true,
          hint: Text(
            "Select",
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          dropdownColor: Colors.white,
          itemHeight: 50,
          items: provider.outProductionUnits.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  value,
                  style: TextStyle(
                      fontSize: font14, fontWeight: wt400, color: black1111),
                ),
              ),
            );
          }).toList(),
          onChanged: (newValue) => provider.setSelectedUnit(newValue),
        ),
      ),
    );
  }

  Widget _buildInventoryItems(
      BuildContext context, StoreManagerProvider provider) {
    if (provider.selectedUnit == null) {
      return const SizedBox.shrink();
    }

    return Consumer<StoreManagerWebProvider>(
        builder: (context3, value5, child) {
      return Column(
        children: [
          // Check if the selected unit is DXB or AUH
          if (provider.selectedUnit == "Production Unit DXB" ||
              provider.selectedUnit == "Production Unit AUH") ...[
            BottleInputWidget(
              controller: value5.filledFiveGallonBottle,
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/bottleFilled_Img.png',
              quantityBoxColor: greenFFD9,
              bottleText: value5.fiveGallonList.isNotEmpty
                  ? value5.fiveGallonList.first.productName
                  : 'Loading...',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            BottleInputWidget(
              controller: value5.emptyFiveGallonBottle,
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/bottleEmpty_Img.png',
              quantityBoxColor: greenFFD9,
              bottleText: 'Empty Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
          ]
          // If the selected unit is Bottle Manufacturing Unit or Scrap, show only empty container
          else if (provider.selectedUnit == "Bottle Manufacturing Unit" ||
              provider.selectedUnit == "Scrap") ...[
            BottleInputWidget(
              controller: value5.emptyFiveGallonBottle,
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/bottleEmpty_Img.png',
              quantityBoxColor: greenFFD9,
              bottleText: 'Empty Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
          ],

            if (provider.selectedUnit == "Production Unit DXB" ||
                provider.selectedUnit == "Production Unit AUH" ||
                provider.selectedUnit == "Bottle Manufacturing Unit" ||
                provider.selectedUnit == "Scrap") ...[
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Products',
                    fontSize: font14,
                    fontweight: FontWeight.w400,
                  ),
                ],
              ),
              sizedBoxHT10,
              Consumer<StoreManagerWebProvider>(
                builder: (context1,value7,child) {
                  Set<String> fiveGallonProductIds = value7.fiveGallonList
                      .map((product) => product.productId)
                      .toSet();


                  final filteredProducts = value7.inventoryProducts
                      .where((product) => !fiveGallonProductIds.contains(product.productId))
                      .toList();
                  return ListView.builder(
                    itemCount: filteredProducts.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = filteredProducts[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10),
                        child: ProductsWidget(
                          iconData: Icons.arrow_upward_sharp,
                          productColor: redD0CA,
                          backgroundColor: Colors.white,
                          quantityBoxColor: whiteF7F7,
                          bottleText: item.productName,
                          packageImagePath: 'assets/icons/package-received.png',
                          controller: value7.quantityControllers[item.productId],
                        ),
                      );
                    },
                  );
                }
              ),
            ],
            sizedBoxHT10,
            Consumer<StoreManagerWebProvider>(
              builder: (context2,man,child) {

                return TextFormField_Widget(
                  title: "Remarks",
                  titleColor: grey9B9B,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                  controller: man.remarckController,
                );
              }
            ),
            sizedBoxHT20,
            SizedBox(
              height: 50,
              width: double.infinity,
              child: PrimaryButton_Widget(
                text: 'Submit',
                fontSize: font14,
                onPressed: () async {
                  String? errorMessage;

                  // Check if selectedUnit is null
                  if (value5.selectedUnit == null) {
                    errorMessage = 'Please select an Inventory From option';
                  }
                  // Check if remarks is empty
                  else if (value5.remarckController.text.isEmpty) {
                    errorMessage = 'Please enter Remarks';
                  }
                  // Check if at least one relevant field has a value
                  else {
                    bool hasAtLeastOneValue = false;

                    // Check fields based on selectedUnit
                    if (value5.selectedUnit == "Production Unit DXB" ||
                        value5.selectedUnit == "Production Unit AUH") {
                      if (value5.filledFiveGallonBottle.text.isNotEmpty ||
                          value5.emptyFiveGallonBottle.text.isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    } else if (value5.selectedUnit == "Bottle Manufacturing Unit") {
                      if (value5.emptyFiveGallonBottle.text.isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    } else if (value5.selectedUnit == "Purchase") {
                      if (value5.noonElectronics.text.isNotEmpty) {
                        hasAtLeastOneValue = true;
                      }
                    }

                    // Check quantity controllers for non-Purchase units
                    if (value5.selectedUnit != "Purchase") {
                      for (var controller in value5.quantityControllers.values) {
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
                        onConfirm: () {
                          Provider.of<StoreManagerWebProvider>(context, listen: false)
                              .addInventoryOut(context);
                          callNextReplacement(HomeScreenForStoreManagerWeb(), context);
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
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerProvider>(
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
          child: SingleChildScrollView(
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
          ),
        );
      },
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
  });

  @override
  Widget build(BuildContext context) {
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
                      onChanged: onChanged,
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
  final double? imageScale;
  final String? productId;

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
    this.imageScale = 4.0,
    this.bottleImgScale=4.0,
    this.productId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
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
                      // onChanged: (value) async {
                      //   // Check if quantity exceeds available stock
                      //   if (value.isNotEmpty) {
                      //     bool isValid = await provider.validateStockQuantity(
                      //       productId??'',
                      //       value,
                      //       bottleText,
                      //       context,
                      //     );
                      //
                      //     if (!isValid) {
                      //       // Get available stock to show in the message
                      //       int availableStock = await provider.getAvailableStockForProduct(productId??"");
                      //
                      //       // Show out of stock message
                      //       provider.showOutOfStockSnackBar(context, bottleText, availableStock);
                      //
                      //     }
                      //   }
                      //
                      //   // Call the original onChanged if provided
                      //   if (onChanged != null) {
                      //     onChanged!(value);
                      //   }
                      // },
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