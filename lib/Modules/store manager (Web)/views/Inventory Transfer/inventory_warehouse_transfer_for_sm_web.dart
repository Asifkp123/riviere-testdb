import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/modalClass.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';
import '../../../Common/web_coupon_camera_scanner_dialog.dart';
import '../homeScreen/home_screen.dart';
import 'inventory_warehouse_transferPreview.dart';

class wareHouseTransferScreen extends StatelessWidget {
   wareHouseTransferScreen({super.key});

  // Extract reusable widgets
  Widget _buildBackButton(BuildContext context) {
    final provider =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    return InkWell(
      onTap: () => provider.backToPreviousScreen(),
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: whiteFFFF,
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 16,
            ),
          ],
          border: Border.all(color: greyEBEB),
        ),
        child: const Icon(Icons.chevron_left, color: black1111),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final providerDash =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    final storeManagerProvider = Provider.of<StoreManagerWebProvider>(context);
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.of(context).size.width;
    TextEditingController routeController = TextEditingController();
    if (storeManagerProvider.focusNodes.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        storeManagerProvider.initializeFocusNodes();
      });
    }

    if (storeManagerProvider.focusNodesUnloading.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        storeManagerProvider.initializeFocusNodesUnloading();
      });
    }

    return Scaffold(
      backgroundColor: whiteFFFF,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Consumer<StoreManagerWebProvider>(
        builder: (context1, value1, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FloatingActionButton.extended(
                      heroTag: 'warehouseClearFab',
                      onPressed: () {
                        providerDash.backToPreviousScreen();
                      },
                      backgroundColor: whiteFFFF,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                        side: const BorderSide(color: blue3F9D),
                      ),
                      label: Text(
                        'Clear',
                        style: GoogleFonts.poppins(
                          color: blue3F9D,
                          fontWeight: wt600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT20,
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FloatingActionButton.extended(
                      heroTag: 'warehouseContinueFab',
                      onPressed: value1.isValidating
                          ? null
                          : () async {
                              final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                              final dashPro = Provider.of<DashboardScreenProviderForStoreManager>(context, listen: false);
                              bool isStockValid = await provider.validateAllStocksBeforeContinueWareHouse(context);

                              if (!isStockValid) {
                                return;
                              }
                              String? errorMessage;

                              // Check if selectedRegion is empty
                              if (provider.selectedRegion.isEmpty) {
                                errorMessage = 'Please select a Warehouse';
                              } else {
                                // Check if at least one controller has a value
                                bool hasAtLeastOneValue = false;

                                // Check loading controllers
                                if (provider.loadedFiveGallonBottleWareHouseController.text.isNotEmpty ||
                                    provider.loadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty) {
                                  hasAtLeastOneValue = true;
                                }

                                // Check unloading controllers
                                if (provider.unloadedFiveGallonBottleWareHouseController.text.isNotEmpty ||
                                    provider.unloadedEmptyFiveGallonBottleWareHouseController.text.isNotEmpty) {
                                  hasAtLeastOneValue = true;
                                }

                                // Check warehouseLoadedList controllers
                                for (var item in provider.warehouseLoadedList) {
                                  if (item.controller.text.isNotEmpty) {
                                    hasAtLeastOneValue = true;
                                    break;
                                  }
                                }
                                for (var item in provider.warehouseUnloadedList) {
                                  if (item.controller.text.isNotEmpty) {
                                    hasAtLeastOneValue = true;
                                    break;
                                  }
                                }

                                // Check warehouseUnloadedList controllers
                                for (var item in provider.warehouseUnloadedList) {
                                  if (item.controller.text.isNotEmpty) {
                                    hasAtLeastOneValue = true;
                                    break;
                                  }
                                }
                                // Check coupon controllers (Bulk or Serialized)
                                if (!hasAtLeastOneValue) {
                                  if (provider.isWarehouseSerializedTransfer) {
                                    final entries = provider.getWarehouseSerializedTransferEntries();
                                    for (var entry in entries) {
                                      if (entry.coupon == null) continue;
                                      for (var r in entry.ranges) {
                                        final s = int.tryParse(r.startController.text.trim());
                                        final end = int.tryParse(r.endController.text.trim());
                                        if (s != null && end != null && s > 0 && end >= s) {
                                          hasAtLeastOneValue = true;
                                          break;
                                        }
                                      }
                                      if (hasAtLeastOneValue) break;
                                    }
                                  } else {
                                    for (var controller in provider.couponQuantityControllers.values) {
                                      if (controller.text.isNotEmpty && (int.tryParse(controller.text) ?? 0) > 0) {
                                        hasAtLeastOneValue = true;
                                        break;
                                      }
                                    }
                                  }
                                }

                                // Additional validation for Serialized transfer if active
                                if (provider.isWarehouseSerializedTransfer) {
                                  final entries = provider.getWarehouseSerializedTransferEntries();
                                  for (int i = 0; i < entries.length; i++) {
                                    final entry = entries[i];
                                    bool anyRangeFilled = entry.ranges.any((r) =>
                                        r.startController.text.trim().isNotEmpty ||
                                        r.endController.text.trim().isNotEmpty);
                                    if (anyRangeFilled && entry.coupon == null) {
                                      errorMessage = 'Please select a coupon series for Series #${i + 1}';
                                      break;
                                    }
                                    for (int r = 0; r < entry.ranges.length; r++) {
                                      final range = entry.ranges[r];
                                      final sText = range.startController.text.trim();
                                      final eText = range.endController.text.trim();
                                      if (sText.isNotEmpty || eText.isNotEmpty) {
                                        final s = int.tryParse(sText);
                                        final e = int.tryParse(eText);
                                        if (s == null || e == null || s <= 0) {
                                          errorMessage = 'Please enter valid positive book numbers for Range #${r + 1} in Series #${i + 1}';
                                          break;
                                        }
                                        if (e < s) {
                                          errorMessage = 'Start book cannot be greater than end book in Range #${r + 1}';
                                          break;
                                        }
                                      }
                                    }
                                    if (errorMessage != null) break;
                                  }
                                }

                                if (!hasAtLeastOneValue && errorMessage == null) {
                                  errorMessage = 'Please enter at least one quantity';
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
                              dashPro.showTransferPreviewWareHouseScreen();
                            },
                      backgroundColor: blue3F9D,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      label: value1.isValidating
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Continue',
                              style: GoogleFonts.poppins(
                                color: whiteFFFF,
                                fontWeight: wt600,
                                fontSize: 14,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Consumer<StoreManagerWebProvider>(
            builder: (context1,value1,child) {
              List<LoadedClassStoreManager> petBottlesLoadingList = value1.warehouseLoadedList
                  .where((item) => item.productCategory == "Pet Bottles")
                  .toList();

              List<LoadedClassStoreManager> accessoriesLoadingList = value1.warehouseLoadedList
                  .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                  .toList();

              List<UnloadedClassStoreManager> petBottlesUnloadedList = value1.warehouseUnloadedList
                  .where((item) => item.productCategory == "Pet Bottles")
                  .toList();

              List<UnloadedClassStoreManager>  accessoriesUnloadedList = value1.warehouseUnloadedList
                  .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                  .toList();
              return Padding(
                padding: const EdgeInsets.all(15),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 6.0,
                        spreadRadius: 0.0,
                        offset: Offset(0, 0),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyEBEB),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildBackButton(context),
                            SizedBox(width: size.width / 50),
                            const Text_Widget(
                              text: "Transfer Status",
                              fontSize: 18,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Route Selection
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('WareHouse',
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                              ),
                            )),
                      ),
                       sizedBoxHT10,
                      Align(
                        alignment: Alignment.topLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                          child: Consumer<StoreManagerWebProvider>(
                            builder: (context, provider, child) {
                              final availableRegions = provider.regionNames
                                  .where((name) =>
                                      name.trim().isNotEmpty &&
                                      name != provider.currentStaffDetails?.staffRegion)
                                  .toSet()
                                  .toList();

                              final selectedRegionValue =
                                  availableRegions.contains(provider.selectedRegion)
                                      ? provider.selectedRegion
                                      : null;

                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    isExpanded: true,
                                    icon: provider.selectedRegion.isEmpty
                                        ? const Icon(Icons.keyboard_arrow_down, color: grey5454)
                                        : GestureDetector(
                                      onTap: () {
                                        provider.selectTypee('');
                                      },
                                      child: const Icon(Icons.clear, size: 19, color: grey5454),
                                    ),
                                    hint: Text(
                                      "Select Region",
                                      style: TextStyle(
                                        color: grey5454,
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: wt500,
                                        height: 0,
                                      ),
                                    ),
                                    value: selectedRegionValue,
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        provider.selectTypee(newValue);
                                      }
                                    },
                                    items: availableRegions
                                        .map<DropdownMenuItem<String>>((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: TextStyle(
                                            fontWeight: wt400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    dropdownColor: Colors.white,
                                    style: TextStyle(
                                      fontWeight: wt400,
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                        ),
                      ),
                      sizedBoxHT20,

                      // staff selection..............
                      if (value1.selectedRegion.isNotEmpty) ...[

                        // Main Content..........
                        Column(
                          children: [
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text_Widget(
                                    text: 'Loading',
                                    fontSize: font22,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  sizedBoxHT10,
                                  BottleInputWidget(
                                    controller: value1.loadedFiveGallonBottleWareHouseController,
                                    backgroundColor: greenFFBA,
                                    bottleImagePath: 'assets/bottleFilled_Img.png',
                                    quantityBoxColor: greenFFD9,
                                    bottleText: value1.warehouseFiveGallonList.isNotEmpty
                                        ? value1.warehouseFiveGallonList.first.productName
                                        : 'loading.....',
                                    packageImagePath: 'assets/icons/package-received.png',
                                    bottleType: "FILLED",
                                    focusNode: value1.getFocusNode(0),
                                    fieldIndex: 0,
                                    onSubmitted: (_) => value1.handleEnterKey(fieldIndex: 0),
                                  ),
                                  sizedBoxHT10,
                                  BottleInputWidget(
                                    controller: value1.loadedEmptyFiveGallonBottleWareHouseController,
                                    backgroundColor: greenFFBA,
                                    bottleImagePath: 'assets/bottleEmpty_Img.png',
                                    quantityBoxColor: greenFFD9,
                                    bottleText: 'Empty Five Gallon Bottle',
                                    packageImagePath: 'assets/icons/package-received.png',
                                    bottleType: "EMPTY",
                                    focusNode: value1.getFocusNode(1),
                                    fieldIndex: 1,
                                    onSubmitted: (_) => value1.handleEnterKey(fieldIndex: 1),
                                  ),
                                  sizedBoxHT10,
                                  Container(
                                    padding: EdgeInsets.symmetric(vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(23),
                                    ),
                                    child: InkWell(
                                      onTap: value1.toggleDropdown,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(horizontal: 12),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: "Other Products",
                                              fontSize: font20,
                                              fontweight: wt400,
                                              color: black1111,
                                            ),
                                            InkWell(
                                              onTap: value1.toggleDropdown,
                                              child: CircleAvatar(
                                                backgroundColor: whiteFFFF,
                                                radius: 15,
                                                child: Center(
                                                  child: Icon(
                                                    value1.isDropdownVisible
                                                        ? Icons.keyboard_arrow_up
                                                        : Icons.keyboard_arrow_down,
                                                    color: black1111,
                                                    weight: 2,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (value1.isDropdownVisible)
                                    Column(
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text_Widget(
                                            text: "Pet Bottles",
                                            fontSize: font16,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        ListView.builder(
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: petBottlesLoadingList.length,
                                          itemBuilder: (context, index) {
                                            List<LoadedClassStoreManager> petBottlesLoadingList = value1.loadingList
                                                .where((item) => item.productCategory == "Pet Bottles")
                                                .toList();
                                            final item = petBottlesLoadingList[index];
                                            final focusIndex = 2 + index;
                                            return Padding(
                                              padding: const EdgeInsets.only(bottom: 10),
                                              child: ProductsWidget(
                                                controller: item.controller,
                                                iconData: Icons.arrow_upward_outlined,
                                                productColor: greenFFBA,
                                                backgroundColor: Colors.white,
                                                quantityBoxColor: whiteF7F7,
                                                bottleText: item.productName,
                                                packageImagePath:
                                                'assets/icons/package-received.png',
                                                productId: item.productId,
                                                focusNode: value1.getFocusNode(focusIndex),
                                                fieldIndex: focusIndex,
                                                onSubmitted: (_) => value1.handleEnterKey(fieldIndex: focusIndex),
                                              ),
                                            );
                                          },
                                        ),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text_Widget(
                                            text: "Accessories",
                                            fontSize: font16,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        ListView.builder(
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: accessoriesLoadingList.length,
                                          itemBuilder: (context, index) {
                                            List<LoadedClassStoreManager> petBottlesLoadingList = value1.loadingList
                                                .where((item) => item.productCategory == "Pet Bottles")
                                                .toList();
                                            final item = accessoriesLoadingList[index];
                                            final focusIndex = petBottlesLoadingList.length+ 2 + index;
                                            return Padding(
                                              padding: const EdgeInsets.only(bottom: 10),
                                              child: ProductsWidget(
                                                controller: item.controller,
                                                iconData: Icons.arrow_upward_outlined,
                                                productColor: greenFFBA,
                                                backgroundColor: Colors.white,
                                                quantityBoxColor: whiteF7F7,
                                                bottleText: item.productName,
                                                packageImagePath:
                                                'assets/icons/package-received.png',
                                                productId: item.productId,
                                                focusNode: value1.getFocusNode(focusIndex),
                                                fieldIndex: focusIndex,
                                                onSubmitted: (_) => value1.handleEnterKey(fieldIndex: focusIndex),
                                              ),
                                            );
                                          },
                                        ),

                                        sizedBoxHT15,
                                        // Coupons Header with Unlocked Mode Toggle (Bulk vs Serialized)
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: "Coupons",
                                              fontSize: font16,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                            // Serialized vs Bulk Toggle Pills
                                            Container(
                                              padding: const EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(9),
                                                color: greyF3F3,
                                                border: Border.all(color: greyEBEB),
                                              ),
                                              child: Row(
                                                children: [
                                                  // Bulk Transfer Pill
                                                  InkWell(
                                                    onTap: () {
                                                      if (value1.isWarehouseSerializedTransfer) {
                                                        value1.setWarehouseSerializedTransfer(false);
                                                      }
                                                    },
                                                    borderRadius: BorderRadius.circular(7),
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                      decoration: BoxDecoration(
                                                        color: !value1.isWarehouseSerializedTransfer ? blue3F9D : Colors.transparent,
                                                        borderRadius: BorderRadius.circular(7),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.format_list_numbered,
                                                            size: 14,
                                                            color: !value1.isWarehouseSerializedTransfer ? Colors.white : grey5454,
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Text(
                                                            'Bulk Quantity',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold,
                                                              color: !value1.isWarehouseSerializedTransfer ? Colors.white : grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  // Serialized Transfer Pill (UNLOCKED!)
                                                  InkWell(
                                                    onTap: () {
                                                      if (!value1.isWarehouseSerializedTransfer) {
                                                        value1.setWarehouseSerializedTransfer(true);
                                                      }
                                                    },
                                                    borderRadius: BorderRadius.circular(7),
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                      decoration: BoxDecoration(
                                                        color: value1.isWarehouseSerializedTransfer ? blue3F9D : Colors.transparent,
                                                        borderRadius: BorderRadius.circular(7),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.qr_code_scanner,
                                                            size: 14,
                                                            color: value1.isWarehouseSerializedTransfer ? Colors.white : grey5454,
                                                          ),
                                                          const SizedBox(width: 5),
                                                          Text(
                                                            'Serialized (Book Range)',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold,
                                                              color: value1.isWarehouseSerializedTransfer ? Colors.white : grey5454,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,

                                        // Mode 1: Bulk Transfer (By Quantity)
                                        if (!value1.isWarehouseSerializedTransfer)
                                          ListView.builder(
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemCount: value1.regionCoupons.length,
                                            itemBuilder: (context, index) {
                                              final coupon = value1.regionCoupons[index];
                                              final focusIndex = petBottlesLoadingList.length + accessoriesLoadingList.length + 2 + index;
                                              value1.couponQuantityControllers.putIfAbsent(
                                                coupon.couponId,
                                                () => TextEditingController(),
                                              );
                                              return Padding(
                                                padding: const EdgeInsets.only(bottom: 10),
                                                child: ProductsWidget(
                                                  controller: value1.couponQuantityControllers[coupon.couponId],
                                                  iconData: Icons.arrow_upward_outlined,
                                                  productColor: greenFFBA,
                                                  backgroundColor: Colors.white,
                                                  quantityBoxColor: whiteF7F7,
                                                  bottleText: coupon.name,
                                                  packageImagePath: 'assets/icons/package-received.png',
                                                  focusNode: value1.getFocusNode(focusIndex),
                                                  fieldIndex: focusIndex,
                                                  onSubmitted: (_) => value1.handleEnterKey(fieldIndex: focusIndex),
                                                ),
                                              );
                                            },
                                          ),

                                        // Mode 2: Serialized Transfer (By Book Range / Barcode Scanning)
                                        if (value1.isWarehouseSerializedTransfer)
                                          Container(
                                            padding: const EdgeInsets.all(14),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: whiteEBEB, width: 1.2),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x0A000000),
                                                  blurRadius: 6,
                                                  offset: Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Subheader with Add Series button
                                                Row(
                                                  children: [
                                                    CircleAvatar(
                                                      backgroundColor: blueDBF3.withValues(alpha: 0.5),
                                                      radius: 14,
                                                      child: const Icon(Icons.menu_book, color: blue3F9D, size: 16),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    const Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            'Serialized Book Range Transfer',
                                                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: black1111),
                                                          ),
                                                          Text(
                                                            'Define book ranges or scan coupon barcodes to transfer to target warehouse',
                                                            style: TextStyle(fontSize: 11, color: grey5454),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    OutlinedButton.icon(
                                                      onPressed: () {
                                                        value1.addWarehouseSerializedTransferEntry();
                                                      },
                                                      icon: const Icon(Icons.add, size: 14, color: blue3F9D),
                                                      label: const Text(
                                                        'Add Series',
                                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: blue3F9D),
                                                      ),
                                                      style: OutlinedButton.styleFrom(
                                                        side: const BorderSide(color: blue3F9D),
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 14),

                                                // Series entries list
                                                Builder(
                                                  builder: (context) {
                                                    final entries = value1.getWarehouseSerializedTransferEntries();
                                                    return ListView.separated(
                                                      shrinkWrap: true,
                                                      physics: const NeverScrollableScrollPhysics(),
                                                      itemCount: entries.length,
                                                      separatorBuilder: (context, _) => const SizedBox(height: 14),
                                                      itemBuilder: (context, sIdx) {
                                                        final entry = entries[sIdx];
                                                        final coupon = entry.coupon;

                                                        int seriesTotalBooks = 0;
                                                        int seriesValidRanges = 0;
                                                        for (final r in entry.ranges) {
                                                          final s = int.tryParse(r.startController.text.trim());
                                                          final end = int.tryParse(r.endController.text.trim());
                                                          if (s != null && end != null && s > 0 && end >= s && coupon != null) {
                                                            seriesTotalBooks += (end - s + 1);
                                                            seriesValidRanges++;
                                                          }
                                                        }
                                                        final hasValidRange = seriesTotalBooks > 0;

                                                        final uniqueCoupons = <String, CouponModel>{};
                                                        for (final c in value1.regionCoupons) {
                                                          if (c.couponId.isNotEmpty && !uniqueCoupons.containsKey(c.couponId)) {
                                                            uniqueCoupons[c.couponId] = c;
                                                          }
                                                        }
                                                        final selectedCouponId = uniqueCoupons.containsKey(entry.coupon?.couponId)
                                                            ? entry.coupon?.couponId
                                                            : null;

                                                        return Container(
                                                          padding: const EdgeInsets.all(12),
                                                          decoration: BoxDecoration(
                                                            color: whiteF7F7,
                                                            borderRadius: BorderRadius.circular(10),
                                                            border: Border.all(
                                                              color: hasValidRange ? blue3F9D.withValues(alpha: 0.35) : whiteE6E6,
                                                              width: hasValidRange ? 1.4 : 1,
                                                            ),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              // Row with Entry Badge and Remove Series Button
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  Row(
                                                                    children: [
                                                                      Container(
                                                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                        decoration: BoxDecoration(
                                                                          color: blue3F9D.withValues(alpha: 0.12),
                                                                          borderRadius: BorderRadius.circular(6),
                                                                        ),
                                                                        child: Text(
                                                                          'Series #${sIdx + 1}',
                                                                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: blue3F9D),
                                                                        ),
                                                                      ),
                                                                      if (hasValidRange) ...[
                                                                        const SizedBox(width: 8),
                                                                        Container(
                                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                          decoration: BoxDecoration(
                                                                            color: Colors.green.withValues(alpha: 0.12),
                                                                            borderRadius: BorderRadius.circular(6),
                                                                          ),
                                                                          child: Text(
                                                                            '$seriesTotalBooks Books Ready ($seriesValidRanges ${seriesValidRanges == 1 ? "range" : "ranges"})',
                                                                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ],
                                                                  ),
                                                                  if (entries.length > 1)
                                                                    InkWell(
                                                                      onTap: () {
                                                                        value1.removeWarehouseSerializedTransferEntry(sIdx);
                                                                      },
                                                                      borderRadius: BorderRadius.circular(6),
                                                                      child: const Padding(
                                                                        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                                                        child: Row(
                                                                          children: [
                                                                            Icon(Icons.delete_outline, size: 14, color: Colors.red),
                                                                            SizedBox(width: 4),
                                                                            Text('Remove', style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.w600)),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                ],
                                                              ),
                                                              const SizedBox(height: 10),

                                                              // Dropdown to select coupon series
                                                              const Text(
                                                                'Select Coupon Series',
                                                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: grey5454),
                                                              ),
                                                              const SizedBox(height: 4),
                                                              Container(
                                                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                                                decoration: BoxDecoration(
                                                                  color: whiteFFFF,
                                                                  borderRadius: BorderRadius.circular(8),
                                                                  border: Border.all(color: whiteE6E6),
                                                                ),
                                                                child: DropdownButtonHideUnderline(
                                                                  child: DropdownButton<String>(
                                                                    isExpanded: true,
                                                                    icon: const Icon(Icons.keyboard_arrow_down, color: grey5454, size: 20),
                                                                    value: selectedCouponId,
                                                                    hint: const Text('Choose a coupon series...', style: TextStyle(color: grey5454, fontSize: 12)),
                                                                    items: uniqueCoupons.values.map((couponItem) {
                                                                      final seriesName = (couponItem.serialNumber.trim().isNotEmpty
                                                                              ? couponItem.serialNumber.trim()
                                                                              : couponItem.name.split(' ').first)
                                                                          .toUpperCase();
                                                                      final leafCount = couponItem.leafCount > 0 ? couponItem.leafCount : 11;
                                                                      return DropdownMenuItem<String>(
                                                                        value: couponItem.couponId,
                                                                        child: Row(
                                                                          children: [
                                                                            Text(couponItem.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: black1111)),
                                                                            const SizedBox(width: 8),
                                                                            Container(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                                                              decoration: BoxDecoration(
                                                                                color: blueDBF3.withValues(alpha: 0.5),
                                                                                borderRadius: BorderRadius.circular(4),
                                                                              ),
                                                                              child: Text('Series: $seriesName', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: blue3F9D)),
                                                                            ),
                                                                            const SizedBox(width: 6),
                                                                            Container(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                                                              decoration: BoxDecoration(
                                                                                color: greyF3F3,
                                                                                borderRadius: BorderRadius.circular(4),
                                                                              ),
                                                                              child: Text('$leafCount Leafs', style: const TextStyle(fontSize: 10, color: grey5454)),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      );
                                                                    }).toList(),
                                                                    onChanged: (val) {
                                                                      entry.coupon = val != null ? uniqueCoupons[val] : null;
                                                                      value1.notify();
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(height: 12),

                                                              // Ranges Section Header
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                  const Text('Book Number Ranges', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: grey5454)),
                                                                  Text('${entry.ranges.length} ${entry.ranges.length == 1 ? "range" : "ranges"}', style: const TextStyle(fontSize: 11, color: grey8585)),
                                                                ],
                                                              ),
                                                              const SizedBox(height: 6),

                                                              // Ranges list
                                                              ListView.separated(
                                                                shrinkWrap: true,
                                                                physics: const NeverScrollableScrollPhysics(),
                                                                itemCount: entry.ranges.length,
                                                                separatorBuilder: (context, _) => const SizedBox(height: 8),
                                                                itemBuilder: (context, rIdx) {
                                                                  final range = entry.ranges[rIdx];
                                                                  final rStart = int.tryParse(range.startController.text.trim());
                                                                  final rEnd = int.tryParse(range.endController.text.trim());
                                                                  final hasRange = rStart != null && rEnd != null && rStart > 0 && rEnd >= rStart && coupon != null;

                                                                  return Container(
                                                                    padding: const EdgeInsets.all(10),
                                                                    decoration: BoxDecoration(
                                                                      color: whiteFFFF,
                                                                      borderRadius: BorderRadius.circular(8),
                                                                      border: Border.all(
                                                                        color: hasRange ? blue3F9D.withValues(alpha: 0.35) : whiteE6E6,
                                                                      ),
                                                                    ),
                                                                    child: Column(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Row(
                                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            Row(
                                                                              children: [
                                                                                Container(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                                                  decoration: BoxDecoration(
                                                                                    color: blueDBF3.withValues(alpha: 0.5),
                                                                                    borderRadius: BorderRadius.circular(4),
                                                                                  ),
                                                                                  child: Text('Range #${rIdx + 1}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: blue3F9D)),
                                                                                ),
                                                                                const SizedBox(width: 8),
                                                                                // Camera Scan Button
                                                                                InkWell(
                                                                                  onTap: () async {
                                                                                    final startScanned = await WebCouponCameraScannerDialog.scanSingle(
                                                                                      context,
                                                                                      title: '1. Scan START Book',
                                                                                      subtitle: coupon != null ? coupon.name : 'Align start coupon barcode in frame',
                                                                                      leafCount: coupon?.leafCount ?? 11,
                                                                                      keepSeries: false,
                                                                                    );
                                                                                    if (startScanned == null || startScanned.isEmpty || !context.mounted) return;
                                                                                    range.startController.text = cleanCouponBarcode(startScanned, leafCount: coupon?.leafCount ?? 11, keepSeries: false);

                                                                                    if (!context.mounted) return;
                                                                                    final endScanned = await WebCouponCameraScannerDialog.scanSingle(
                                                                                      context,
                                                                                      title: '2. Scan END Book',
                                                                                      subtitle: coupon != null ? coupon.name : 'Align end coupon barcode in frame',
                                                                                      leafCount: coupon?.leafCount ?? 11,
                                                                                      keepSeries: false,
                                                                                    );
                                                                                    if (endScanned != null && endScanned.isNotEmpty && context.mounted) {
                                                                                      range.endController.text = cleanCouponBarcode(endScanned, leafCount: coupon?.leafCount ?? 11, keepSeries: false);
                                                                                    }
                                                                                    value1.notify();
                                                                                  },
                                                                                  borderRadius: BorderRadius.circular(4),
                                                                                  child: Container(
                                                                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                                                    decoration: BoxDecoration(
                                                                                      color: blue3F9D.withValues(alpha: 0.1),
                                                                                      borderRadius: BorderRadius.circular(4),
                                                                                      border: Border.all(color: blue3F9D.withValues(alpha: 0.3)),
                                                                                    ),
                                                                                    child: const Row(
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Icon(Icons.camera_alt_outlined, size: 12, color: blue3F9D),
                                                                                        SizedBox(width: 4),
                                                                                        Text('Scan Camera', style: TextStyle(fontSize: 10, color: blue3F9D, fontWeight: FontWeight.bold)),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                if (hasRange) ...[
                                                                                  const SizedBox(width: 8),
                                                                                  Text(
                                                                                    '${rEnd - rStart + 1} Books (${(rEnd - rStart + 1) * (coupon.leafCount > 0 ? coupon.leafCount : 11)} Leafs)',
                                                                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green),
                                                                                  ),
                                                                                ],
                                                                              ],
                                                                            ),
                                                                            if (entry.ranges.length > 1)
                                                                              InkWell(
                                                                                onTap: () {
                                                                                  entry.removeRange(rIdx);
                                                                                  value1.notify();
                                                                                },
                                                                                borderRadius: BorderRadius.circular(4),
                                                                                child: const Padding(
                                                                                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                                                                  child: Row(
                                                                                    children: [
                                                                                      Icon(Icons.close, size: 14, color: Colors.red),
                                                                                      SizedBox(width: 2),
                                                                                      Text('Remove', style: TextStyle(fontSize: 10, color: Colors.red)),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                          ],
                                                                        ),
                                                                        const SizedBox(height: 8),

                                                                        // Start and End text inputs
                                                                        Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: TextFormField(
                                                                                controller: range.startController,
                                                                                focusNode: range.startFocusNode,
                                                                                keyboardType: TextInputType.number,
                                                                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                                                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                                                                decoration: InputDecoration(
                                                                                  isDense: true,
                                                                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                                  labelText: 'Start Book #',
                                                                                  labelStyle: const TextStyle(fontSize: 11, color: grey5454),
                                                                                  hintText: 'e.g. 101',
                                                                                  prefixIcon: const Icon(Icons.numbers, size: 16, color: grey5454),
                                                                                  filled: true,
                                                                                  fillColor: whiteF7F7,
                                                                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: whiteE6E6)),
                                                                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: whiteE6E6)),
                                                                                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: blue3F9D, width: 1.5)),
                                                                                ),
                                                                                onChanged: (val) {
                                                                                  value1.notify();
                                                                                },
                                                                              ),
                                                                            ),
                                                                            const SizedBox(width: 8),
                                                                            Expanded(
                                                                              child: TextFormField(
                                                                                controller: range.endController,
                                                                                focusNode: range.endFocusNode,
                                                                                keyboardType: TextInputType.number,
                                                                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                                                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                                                                decoration: InputDecoration(
                                                                                  isDense: true,
                                                                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                                  labelText: 'End Book #',
                                                                                  labelStyle: const TextStyle(fontSize: 11, color: grey5454),
                                                                                  hintText: 'e.g. 150',
                                                                                  prefixIcon: const Icon(Icons.numbers, size: 16, color: grey5454),
                                                                                  filled: true,
                                                                                  fillColor: whiteF7F7,
                                                                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: whiteE6E6)),
                                                                                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: whiteE6E6)),
                                                                                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: blue3F9D, width: 1.5)),
                                                                                ),
                                                                                onChanged: (val) {
                                                                                  value1.notify();
                                                                                },
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                              const SizedBox(height: 8),

                                                              // Add Range Button within Series
                                                              Align(
                                                                alignment: Alignment.centerLeft,
                                                                child: TextButton.icon(
                                                                  onPressed: () {
                                                                    entry.addRange();
                                                                    value1.notify();
                                                                  },
                                                                  icon: const Icon(Icons.add, size: 14, color: blue3F9D),
                                                                  label: const Text(
                                                                    'Add Another Range for this Series',
                                                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: blue3F9D),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  sizedBoxHT10,
                                ],
                              ),
                            ),
                            // SizedBox(width: size.width * 0.02),
                            // // Unloading Section.......
                            // SingleChildScrollView(
                            //   child: Column(
                            //     crossAxisAlignment: CrossAxisAlignment.start,
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       Text_Widget(
                            //         text: 'Unloading',
                            //         fontSize: font22,
                            //         fontweight: wt500,
                            //         color: black1111,
                            //       ),
                            //       sizedBoxHT10,
                            //       BottleInputWidget(
                            //         controller: value1.unloadedFiveGallonBottleWareHouseController,
                            //         backgroundColor: redD0CA,
                            //         bottleImagePath: 'assets/bottleFilled_Img.png',
                            //         quantityBoxColor: redDFDB,
                            //         bottleText: value1.warehouseFiveGallonList.isNotEmpty
                            //             ? value1.warehouseFiveGallonList.first.productName
                            //             : 'loading.....',
                            //         packageImagePath: 'assets/icons/package-received.png',
                            //       ),
                            //       sizedBoxHT10,
                            //       BottleInputWidget(
                            //         controller: value1.unloadedEmptyFiveGallonBottleWareHouseController,
                            //         backgroundColor: redD0CA,
                            //         bottleImagePath: 'assets/bottleEmpty_Img.png',
                            //         quantityBoxColor: redDFDB,
                            //         bottleText: 'Empty Five Gallon Bottle',
                            //         packageImagePath: 'assets/icons/package-received.png',
                            //       ),
                            //       sizedBoxHT10,
                            //
                            //       InkWell(
                            //         onTap: value1.toggleDropdown2,
                            //         child: Container(
                            //           padding: EdgeInsets.only(bottom: 10),
                            //           child: Row(
                            //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //             children: [
                            //               Text_Widget(
                            //                 text: "Other Products",
                            //                 fontSize: font20,
                            //                 fontweight: wt400,
                            //                 color: black1111,
                            //               ),
                            //               InkWell(
                            //                 onTap: value1.toggleDropdown2,
                            //                 child: CircleAvatar(
                            //                   backgroundColor: whiteFFFF,
                            //                   radius: 15,
                            //                   child: Center(
                            //                     child: Icon(
                            //                       value1.isDropdownVisible2
                            //                           ? Icons.keyboard_arrow_up
                            //                           : Icons.keyboard_arrow_down,
                            //                       color: black1111,
                            //                       weight: 2,
                            //                     ),
                            //                   ),
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //       ),
                            //       if (value1.isDropdownVisible2)
                            //         Column(
                            //           children: [
                            //             Align(
                            //               alignment: Alignment.centerLeft,
                            //               child: Text_Widget(
                            //                 text: "Pet Bottles",
                            //                 fontSize: font16,
                            //                 fontweight: wt400,
                            //                 color: black1111,
                            //               ),
                            //             ),
                            //             sizedBoxHT10,
                            //             ListView.builder(
                            //               shrinkWrap: true,
                            //               physics: const NeverScrollableScrollPhysics(),
                            //               itemCount: petBottlesUnloadedList.length,
                            //               itemBuilder: (context, index) {
                            //                 final item = petBottlesUnloadedList[index];
                            //                 return Padding(
                            //                   padding: const EdgeInsets.only(bottom: 10),
                            //                   child: ProductsWidget(
                            //                     controller: item.controller,
                            //                     iconData: Icons.arrow_downward_sharp,
                            //                     productColor: redD0CA,
                            //                     backgroundColor: Colors.white,
                            //                     quantityBoxColor: whiteF7F7,
                            //                     bottleText: item.productName,
                            //                     packageImagePath:
                            //                     'assets/icons/package-received.png',
                            //                   ),
                            //                 );
                            //               },
                            //             ),
                            //             Align(
                            //               alignment: Alignment.centerLeft,
                            //               child: Text_Widget(
                            //                 text: "Accessories",
                            //                 fontSize: font16,
                            //                 fontweight: wt400,
                            //                 color: black1111,
                            //               ),
                            //             ),
                            //             sizedBoxHT10,
                            //             ListView.builder(
                            //               shrinkWrap: true,
                            //               physics: const NeverScrollableScrollPhysics(),
                            //               itemCount: accessoriesUnloadedList.length,
                            //               itemBuilder: (context, index) {
                            //                 final item = accessoriesUnloadedList[index];
                            //                 return Padding(
                            //                   padding: const EdgeInsets.only(bottom: 10),
                            //                   child: ProductsWidget(
                            //                     controller: item.controller,
                            //                     iconData: Icons.arrow_downward_sharp,
                            //                     productColor: redD0CA,
                            //                     backgroundColor: Colors.white,
                            //                     quantityBoxColor: whiteF7F7,
                            //                     bottleText:item.productName,
                            //                     packageImagePath:
                            //                     'assets/icons/package-received.png',
                            //                   ),
                            //                 );
                            //               },
                            //             ),
                            //           ],
                            //         ),
                            //
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),



                      ],
                    ],
                  ),
                ),
              );
            }
        ),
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
  final String? bottleType;
  final FocusNode? focusNode;
  final int fieldIndex;
  final Function(String)? onSubmitted;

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
    this.bottleImgScale = 4.0,
    this.productId,
    this.bottleType,
    this.focusNode,
    required this.fieldIndex,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);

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
                        if (fieldIndex != null) {
                            provider.currentFocusIndex = fieldIndex!;
                            provider.focusNodes[fieldIndex!].requestFocus();
                            print('Focus set to loading index: $fieldIndex');
                          provider.notifyListeners();
                        }
                      },
                      onSubmitted: onSubmitted,
                      onChanged: (value) {
                        if (onChanged != null) {
                          onChanged!(value);
                        }

                        if (value.isNotEmpty && value.trim().isNotEmpty) {
                          if (bottleType != null) {
                            provider.checkBottleStockRealTime(bottleType!, value, context);
                          }
                          else if (productId != null) {
                            provider.checkProductStockRealTime(productId!, bottleText, value, context);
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
    final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);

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
                          final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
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
                            provider.checkBottleStockRealTime(bottleType!, value, context);
                          }
                          else if (productId != null) {
                            provider.checkProductStockRealTime(productId!, bottleText, value, context);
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
