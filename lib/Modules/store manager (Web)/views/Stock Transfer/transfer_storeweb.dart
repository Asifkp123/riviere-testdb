import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/modalClass.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_preview_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';

class StockTransferPageStoreManagerWeb extends StatelessWidget {
  final String? routeNumber;
  final String? executiveName;
  // final bool routeVisible;
  final bool executiveVisible;
  const StockTransferPageStoreManagerWeb({
    super.key,
    this.routeNumber,
    this.executiveName,
    //this.routeVisible = false,
    this.executiveVisible = false,
  });

  // Extract reusable widgets
  Widget _buildBackButton(BuildContext context) {
    final provider =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    return InkWell(
      onTap: () {
        provider.selectedIndex == 0
            ? provider.backToPreviousrouteBottleStoreWebScreen()
            : provider.backToPreviousScreen();
        provider.routeVisible = false;
      },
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
    print('routeNumber in StockTransferPageStoreManagerWeb: $routeNumber');
    print('executiveVisible in StockTransferPageStoreManagerWeb: $executiveVisible');
    final dashPro = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final storeManagerProvider = Provider.of<StoreManagerWebProvider>(context);
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.of(context).size.width;

    var height = MediaQuery.of(context).size.height;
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
                (!executiveVisible && routeNumber == null)
                    ? Expanded(
                        child: SizedBox(
                          height: 48,
                          child: FloatingActionButton.extended(
                            heroTag: 'stockTransferClearFab',
                            onPressed: () {
                              dashPro.backToPreviousScreen();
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
                      )
                    : const SizedBox(),
                if (!executiveVisible && routeNumber == null) sizedBoxWT20,
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FloatingActionButton.extended(
                      heroTag: 'stockTransferContinueFab',
                      onPressed: storeManagerProvider.isValidating
                          ? null
                          : () async {
                        // -------------------------------------------------------------
                        // 🛑 1. FIRST CHECK: PENDING STOCK TRANSFER CHECK
                        // -------------------------------------------------------------
                        bool hasPending = await value1.checkTodayPendingStockTransferExists();
                        if (hasPending) {
                          String currentRoute = value1.selectedRoute;
                          String targetName = value1.staffType == 'Sales Executive'
                              ? (value1.selectedExecutive.isNotEmpty
                              ? value1.selectedExecutive
                              : 'Sales Executive')
                              : (currentRoute.isNotEmpty ? "Route $currentRoute" : "Route");
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertBox_PendingTransferExists(
                                targetName: targetName,
                                staffType: value1.staffType,
                              );
                            },
                          );
                          return;
                        }
                              if (dashPro.routeVisible == false) {
                                String? currentExecutiveId = value1.selectedExecutiveId;
                                String? currentRouteNumber = (value1.selectedRouteIdFirst != null && value1.selectedRouteIdFirst!.isNotEmpty)
                                    ? value1.selectedRouteIdFirst
                                    : value1.selectedRouteIdSecond;
                                print("Current Route id: $currentRouteNumber");
                                print(value1.selectedRouteIdSecond);
                                print("Current Executive ID: $currentExecutiveId");
                                print("Selected Staff Type: ${value1.staffType}");
                                bool isSelectionValid = false;

                                if (storeManagerProvider.staffType == "Sales Executive") {
                                  isSelectionValid = storeManagerProvider.selectedExecutive != null &&
                                      storeManagerProvider.selectedExecutive.isNotEmpty;
                                } else if (storeManagerProvider.staffType == "Route") {
                                  isSelectionValid = value1.selected.isNotEmpty;
                                } else {
                                  isSelectionValid = false;
                                }
                                if (!isSelectionValid) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Please select type'),
                                      duration: Duration(seconds: 2),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                bool yesterdayClosed = await value1.checkYesterdayStockClosed(
                                    context,
                                    value1.staffType,
                                    currentRouteNumber,
                                    currentExecutiveId
                                );

                                if (!yesterdayClosed) {
                                  return;
                                }
                                final providernew = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                bool isStockValid = await providernew.validateAllStocksBeforeContinue(context);

                                if (!isStockValid) {
                                  return;
                                }
                                final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                final dash = Provider.of<DashboardScreenProviderForStoreManager>(
                                    context,
                                    listen: false);

                                List<Map<String, dynamic>> loadedOthersData = value1.loadingList
                                    .where((item) =>
                                item.productCategory == "Others" &&
                                    (int.tryParse(item.controller.text) ?? 0) > 0)
                                    .map((item) => {
                                  'productName': item.productName,
                                  'quantity': int.tryParse(item.controller.text) ?? 0,
                                  'productCategory': 'Others',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();

                                List<Map<String, dynamic>> unloadedOthersData = value1.unloadedList
                                    .where((item) =>
                                item.productCategory == "Others" &&
                                    (int.tryParse(item.controller.text) ?? 0) > 0)
                                    .map((item) => {
                                  'productName': item.productName,
                                  'quantity': int.tryParse(item.controller.text) ?? 0,
                                  'productCategory': 'Others',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();
                                List<Map<String, dynamic>> unloadedDamageData = value1.unloadedList
                                    .where((item) =>
                                (item.productCategory == "Five Gallon Filled Damage Bottle" ||
                                    item.productCategory == "Empty Gallon Damage Bottle") &&
                                    (int.tryParse(item.controller.text) ?? 0) > 0)
                                    .map((item) => {
                                  'productName': item.productName,
                                  'quantity': int.tryParse(item.controller.text) ?? 0,
                                  'productCategory': item.productCategory,
                                  'productId': item.productId,
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                  if (item.productName == "Others" && item.additionalController != null)
                                    'remark': item.additionalController!.text,
                                })
                                    .toList();
                                List<Map<String, dynamic>> unloadedServiceCoolerData = provider.unloadedList
                                    .where((item) =>
                                item.subCategoryName == "Service Cooler" &&
                                    (int.tryParse(item.controller.text) ?? 0) > 0)
                                    .map((item) => {
                                  'productName': item.productName,
                                  'quantity': int.tryParse(item.controller.text) ?? 0,
                                  'productCategory': 'Service',
                                  'productId': item.productId,
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();
                                List<Map<String, dynamic>> loadedPetBottleData = value1.loadingList
                                    .where((item) =>
                                item.productCategory ==
                                    "Pet Bottles" &&
                                    (int.tryParse(item
                                        .controller.text) ??
                                        0) >
                                        0)
                                    .map((item) => {
                                  'productName':
                                  item.productName,
                                  'quantity': int.tryParse(item
                                      .controller.text) ??
                                      0,
                                  'productCategory':
                                  'Pet Bottles',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();

                                List<Map<String, dynamic>> loadedAccessoriesData = value1.loadingList.where((item) =>
                                item.productCategory ==
                                    "Accessories" &&
                                    (int.tryParse(item
                                        .controller.text) ??
                                        0) >
                                        0)
                                    .map((item) => {
                                  'productName':
                                  item.productName,
                                  'quantity': int.tryParse(item
                                      .controller.text) ??
                                      0,
                                  'productCategory':
                                  'Accessories',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();

                                List<Map<String, dynamic>> unloadedPetBottleData = value1
                                    .unloadedList
                                    .where((item) =>
                                item.productCategory ==
                                    "Pet Bottles" &&
                                    (int.tryParse(item
                                        .controller.text) ??
                                        0) >
                                        0)
                                    .map((item) => {
                                  'productName':
                                  item.productName,
                                  'quantity': int.tryParse(item
                                      .controller.text) ??
                                      0,
                                  'productCategory':
                                  'Pet Bottles',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();

                                List<Map<String, dynamic>> unloadedAccessoriesData = value1
                                    .unloadedList
                                    .where((item) =>
                                item.productCategory ==
                                    "Accessories" &&
                                    (int.tryParse(item
                                        .controller.text) ??
                                        0) >
                                        0)
                                    .map((item) => {
                                  'productName':
                                  item.productName,
                                  'quantity': int.tryParse(item
                                      .controller.text) ??
                                      0,
                                  'productCategory':
                                  'Accessories',
                                  'productImage': item.productImage,
                                  'ITEM_CODE': item.itemCode,
                                })
                                    .toList();

                                Map<String, dynamic> otherProducts =
                                provider.stockTransferData
                                    ?.otherProducts !=
                                    null
                                    ? Map<String, dynamic>.from(provider
                                    .stockTransferData!
                                    .otherProducts
                                as Map<String, dynamic>)
                                    : {};

                                otherProducts['LOADED'] = [
                                  ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
                                      .where((product) =>
                                  product is Map &&
                                      product['productCategory']?.toString() != 'Pet Bottles' &&
                                      product['productCategory']?.toString() != 'Accessories' &&
                                      product['productCategory']?.toString() != 'Others')
                                      .toList(),
                                  ...loadedPetBottleData,
                                  ...loadedAccessoriesData,
                                  ...loadedOthersData,
                                ];

                                otherProducts['UNLOADED'] = [
                                  ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
                                      .where((product) =>
                                  product is Map &&
                                      product['productCategory']?.toString() != 'Pet Bottles' &&
                                      product['productCategory']?.toString() != 'Accessories' &&
                                      product['productCategory']?.toString() != 'Others' &&
                                      product['productCategory']?.toString() != 'Service' &&
                                      product['productCategory']?.toString() !=
                                          'Five Gallon Filled Damage Bottle' &&
                                      product['productCategory']?.toString() !=
                                          'Empty Gallon Damage Bottle')
                                      .toList(),
                                  ...unloadedPetBottleData,
                                  ...unloadedAccessoriesData,
                                  ...unloadedOthersData,
                                  ...unloadedDamageData,
                                  ...unloadedServiceCoolerData,
                                ];

                                value1.updateStockTransferData(
                                    StockTransferClassForStoreManager(
                                      fiveGallonBottle: int.tryParse(value1
                                          .loadingFiveGallonBottleController
                                          .text) ??
                                          0,
                                      emptyFiveGallonBottle: int.tryParse(value1
                                          .loadedEmptyFiveGallonBottleController
                                          .text) ??
                                          0,
                                      unloadedFiveGallonBottle: int.tryParse(value1
                                          .unloadedFiveGallonBottleController
                                          .text) ??
                                          0,
                                      unloadedEmptyFiveGallonBottle:
                                      int.tryParse(value1
                                          .unloadedEmptyFiveGallonBottleController
                                          .text) ??
                                          0,
                                      otherProducts: otherProducts,
                                    ));
                                dash.showTransferPreviewScreen();
                              } else {
                                final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                String? currentExecutiveId = value1.selectedExecutiveId;
                                String? currentRouteNumber = (value1.selectedRouteIdFirst != null && value1.selectedRouteIdFirst!.isNotEmpty)
                                    ? value1.selectedRouteIdFirst
                                    : value1.selectedRouteIdSecond;
                                print("Current Route id: $currentRouteNumber");
                                print(value1.selectedRouteIdSecond);
                                print("Current Executive ID: $currentExecutiveId");
                                print("Selected Staff Type: ${value1.staffType}");
                                if (value1.staffType == null || value1.staffType.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please select a staff type"),
                                      duration: Duration(seconds: 3),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }
                                bool yesterdayClosed = await value1.checkYesterdayStockClosed(
                                    context,
                                    value1.staffType,
                                    currentRouteNumber,
                                    currentExecutiveId
                                );
                                if (!yesterdayClosed) {
                                  return;
                                }
                                bool isStockValid = await provider.validateAllStocksBeforeContinue(context);

                                if (!isStockValid) {
                                  return;
                                }
                                bool hasAtLeastOneCount = false;

                                if ((int.tryParse(provider.loadingFiveGallonBottleController.text) ?? 0) > 0) {
                                  hasAtLeastOneCount = true;
                                }

                                if ((int.tryParse(provider.loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                                  hasAtLeastOneCount = true;
                                }

                                if ((int.tryParse(provider.unloadedFiveGallonBottleController.text) ?? 0) > 0) {
                                  hasAtLeastOneCount = true;
                                }

                                if ((int.tryParse(provider.unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                                  hasAtLeastOneCount = true;
                                }

                                for (var item in provider.loadingList) {
                                  if ((int.tryParse(item.controller.text) ?? 0) > 0) {
                                    hasAtLeastOneCount = true;
                                    break;
                                  }
                                }

                                if (!hasAtLeastOneCount) {
                                  for (var item in provider.unloadedList) {
                                    if ((int.tryParse(item.controller.text) ?? 0) > 0) {
                                      hasAtLeastOneCount = true;
                                      break;
                                    }
                                  }
                                }

                                if (hasAtLeastOneCount) {
                                  List<Map<String, dynamic>> loadedOthersData = provider.loadingList
                                      .where((item) =>
                                  item.productCategory == "Others" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Others',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();

                                  List<Map<String, dynamic>> unloadedOthersData = provider.unloadedList
                                      .where((item) =>
                                  item.productCategory == "Others" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Others',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();
                                  List<Map<String, dynamic>> unloadedServiceCoolerData = provider.unloadedList
                                      .where((item) =>
                                  item.subCategoryName == "Service Cooler" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Service',
                                    'productId': item.productId,
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();
                                  List<Map<String, dynamic>> unloadedDamageData = value1.unloadedList
                                      .where((item) =>
                                  (item.productCategory == "Five Gallon Filled Damage Bottle" ||
                                      item.productCategory == "Empty Gallon Damage Bottle") &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': item.productCategory,
                                    'productId': item.productId,
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                    if (item.productName == "Others" && item.additionalController != null)
                                      'remark': item.additionalController!.text,
                                  })
                                      .toList();

                                  List<Map<String, dynamic>> loadedPetBottleData = provider.loadingList
                                      .where((item) =>
                                  item.productCategory == "Pet Bottles" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Pet Bottles',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();

                                  List<Map<String, dynamic>> loadedAccessoriesData = provider.loadingList
                                      .where((item) =>
                                  item.productCategory == "Accessories" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Accessories',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();

                                  List<Map<String, dynamic>> unloadedPetBottleData = provider.unloadedList
                                      .where((item) =>
                                  item.productCategory == "Pet Bottles" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Pet Bottles',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();
                                  List<Map<String, dynamic>> unloadedAccessoriesData = provider.unloadedList
                                      .where((item) =>
                                  item.productCategory == "Accessories" &&
                                      (int.tryParse(item.controller.text) ?? 0) > 0)
                                      .map((item) => {
                                    'productName': item.productName,
                                    'quantity': int.tryParse(item.controller.text) ?? 0,
                                    'productCategory': 'Accessories',
                                    'productImage': item.productImage,
                                    'ITEM_CODE': item.itemCode,
                                  })
                                      .toList();

                                  Map<String, dynamic> otherProducts = provider.stockTransferData?.otherProducts != null
                                      ? Map<String, dynamic>.from(provider.stockTransferData!.otherProducts as Map<String, dynamic>)
                                      : {};

                                  otherProducts['LOADED'] = [
                                    ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
                                        .where((product) =>
                                    product is Map &&
                                        product['productCategory']?.toString() != 'Pet Bottles' &&
                                        product['productCategory']?.toString() != 'Accessories' &&
                                        product['productCategory']?.toString() != 'Others')
                                        .toList(),
                                    ...loadedPetBottleData,
                                    ...loadedAccessoriesData,
                                    ...loadedOthersData,
                                  ];

                                  otherProducts['UNLOADED'] = [
                                    ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
                                        .where((product) =>
                                    product is Map &&
                                        product['productCategory']?.toString() != 'Pet Bottles' &&
                                        product['productCategory']?.toString() != 'Accessories' &&
                                        product['productCategory']?.toString() != 'Others' &&
                                        product['productCategory']?.toString() != 'Service' &&
                                        product['productCategory']?.toString() !=
                                            'Five Gallon Filled Damage Bottle' &&
                                        product['productCategory']?.toString() !=
                                            'Empty Gallon Damage Bottle')
                                        .toList(),
                                    ...unloadedPetBottleData,
                                    ...unloadedAccessoriesData,
                                    ...unloadedOthersData,
                                    ...unloadedDamageData,
                                    ...unloadedServiceCoolerData,
                                  ];

                                  provider.updateStockTransferData(StockTransferClassForStoreManager(
                                    fiveGallonBottle: int.tryParse(provider.loadingFiveGallonBottleController.text) ?? 0,
                                    emptyFiveGallonBottle: int.tryParse(provider.loadedEmptyFiveGallonBottleController.text) ?? 0,
                                    unloadedFiveGallonBottle: int.tryParse(provider.unloadedFiveGallonBottleController.text) ?? 0,
                                    unloadedEmptyFiveGallonBottle: int.tryParse(provider.unloadedEmptyFiveGallonBottleController.text) ?? 0,
                                    otherProducts: otherProducts,
                                  ));

                                  provider.calculateAndUpdateRemainingStock();
                                  dashPro.showTransferPreviewScreenForRoute();
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Please enter at least one Stock"),
                                      duration: Duration(seconds: 3),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              }
                            },
                      backgroundColor: blue3F9D,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      label: storeManagerProvider.isValidating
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
            builder: (context1, value1, child) {
              int fieldIndex= 0;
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

                      (!executiveVisible && routeNumber == null)
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [

                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                storeManagerProvider.clearSelection();
                                storeManagerProvider.selectStaffType('Route');
                              },
                              child: Container(
                                height: 35,
                                decoration: BoxDecoration(
                                  color: storeManagerProvider.staffType ==
                                      'Route'
                                      ? Color(0xFF008ED0)
                                      : Colors.white,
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
                                    'Route',
                                    style: TextStyle(
                                      color: storeManagerProvider.staffType ==
                                          'Route'
                                          ? Colors.white
                                          : Color(0xFF111111),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                storeManagerProvider.clearSelection();
                                storeManagerProvider.selectStaffType('Sales Executive');
                              },
                              child: Container(
                                height: 35,
                                decoration: BoxDecoration(
                                  color: storeManagerProvider.staffType ==
                                      'Sales Executive'
                                      ? Color(0xFF008ED0)
                                      : Colors.white,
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
                                    'Sales Executive',
                                    style: TextStyle(
                                      color: storeManagerProvider.staffType ==
                                          'Sales Executive'
                                          ? Colors.white
                                          : Color(0xFF111111),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                        ],
                      )
                          : SizedBox(), // Empty widget if routeNumber doesn't exist
                      sizedBoxHT10,
                      (!executiveVisible && routeNumber == null &&
                          storeManagerProvider.staffType == "Sales Executive")
                          ? Container(
                        height: 50,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: Colors.black.withOpacity(0.15))),
                        child: storeManagerProvider.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : SalesExecutiveDropdown(),
                      )
                          :

                      // Route Selection
                      sizedBoxHT10,
                      (!executiveVisible && routeNumber == null &&
                          storeManagerProvider.staffType == 'Route')
                          ? Align(
                        alignment: Alignment.topLeft,
                        child: RouteSelectionWidget(width: width),
                      )
                          : SizedBox(),
                      sizedBoxHT20,

                      // staff selection..............
                      if (value1.selectedRoute.isNotEmpty ||
                          storeManagerProvider.staffType == 'Sales Executive' ||
                          dashPro.routeVisible == true) ...[
                        sizedBoxHT10,
                        // Main Content..........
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
                                controller:
                                value1.loadingFiveGallonBottleController,
                                backgroundColor: greenFFBA,
                                bottleImagePath: 'assets/bottleFilled_Img.png',
                                quantityBoxColor: greenFFD9,
                                bottleText: value1.filledFiveGallonList.isNotEmpty
                                    ? value1.filledFiveGallonList.first.productName
                                    : 'loading.....',
                                packageImagePath:
                                'assets/icons/package-received.png',
                                bottleType: "FILLED",
                                focusNode: value1.getFocusNode(0),
                                fieldIndex: 0,
                                onSubmitted: (_) => value1.handleEnterKey(fieldIndex: 0), // Add onSubmitted
                                // productId:value1.fiveGallonList.first.productId  ,
                              ),
                              sizedBoxHT10,
                              BottleInputWidget(
                                controller:
                                value1.loadedEmptyFiveGallonBottleController,
                                backgroundColor: greenFFBA,
                                bottleImagePath: 'assets/bottleEmpty_Img.png',
                                quantityBoxColor: greenFFD9,
                                bottleText: value1.emptyFiveGallonList.isNotEmpty
                                    ? value1.emptyFiveGallonList.first.productName
                                    : 'Loading...',
                                packageImagePath:
                                'assets/icons/package-received.png',
                                bottleType: "EMPTY",
                                focusNode: value1.getFocusNode(1),
                                fieldIndex: 1,
                                onSubmitted: (_) => value1.handleEnterKey(fieldIndex: 1),
                                // productId:value1.fiveGallonList.first.productId  ,
                              ),
                              sizedBoxHT10,
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(23),
                                ),
                                child: InkWell(
                                  onTap: value1.toggleDropdown,
                                  child: Container(
                                    padding: EdgeInsets.all(10),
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
                              /// Pet Bottles List............
                                Column(
                                  children: [
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Pet Bottles",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("PetBottles",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("PetBottles",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("PetBottles",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("PetBottles",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.productCategory == "Pet Bottles")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.productCategory == "Pet Bottles")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = 2 + index;
                                                      print('Building ProductsWidget for index: $index, focusIndex: $focusIndex');
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value1.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    ///Accessories loaded list......
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Hot & Cool Dispenser",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("hot",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("hot",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("hot",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("hot",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "Hot&CoolDispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "Hot&CoolDispenser")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("Hot&CoolDispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Mini Water Dispenser",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("mini",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("mini",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("mini",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("mini",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "MiniWaterDispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "MiniWaterDispenser")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("MiniWaterDispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Manual Pump",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Pump",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Pump",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Pump",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Pump",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "ManualPump")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "ManualPump")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("ManualPump", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),


                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Bottle Rack",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Rack",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Rack",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Rack",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Rack",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "BottleRack")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "BottleRack")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("BottleRack", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Cup Holder",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("cup",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("cup",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("cup",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("cup",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "Cup holder")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "Cup holder")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("Cup holder", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    ///Others .........
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Other",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Other",sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Other",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Other",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Other",sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.subCategoryName  == "Others")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.loadingList
                                                          .where((item) => item.subCategoryName  == "Others")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("Others", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    /// Serviced Products loaded list......
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Serviced Products",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("serviced", sectionType: "loaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        child: Icon(
                                                          value.isItemExpanded("serviced", sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("serviced", sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("serviced", sectionType: "loaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.loadingList
                                                        .where((item) => item.productName == "Serviced Hot and Cool Dispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final servicedLoadingList = value.loadingList
                                                          .where((item) => item.productName == "Serviced Hot and Cool Dispenser")
                                                          .toList();
                                                      final item = servicedLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSection("Serviced Hot and Cool Dispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: greenFFBA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
                                                          focusNode: value.getFocusNode(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) =>
                                                              value.handleEnterKey(fieldIndex: focusIndex),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),

                                  ],
                                ),

                              sizedBoxHT15,
                            ],
                          ),
                        ),
                        SizedBox(width: size.width * 0.02),
                        // Unloading Section.......
                        SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Text_Widget(
                                    text: 'Unloading',
                                    fontSize: font22,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                  Spacer(),
                                  Expanded(
                                    child: Consumer<StoreManagerWebProvider>(
                                      builder: (context22, provider, child) {
                                        return GestureDetector(
                                          onTap: provider.isLoadingStock
                                              ? null
                                              : () => provider.onCurrentStockButtonPressedForManager(context),
                                          child: Container(
                                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: provider.isLoadingStock
                                                  ? Colors.grey.shade400
                                                  : Color(0xFF008ED0),
                                              borderRadius: BorderRadius.circular(6),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(0.1),
                                                  blurRadius: 2,
                                                  offset: Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                if (provider.isLoadingStock) ...[
                                                  Center(
                                                      child: CircularProgressIndicator()
                                                  ),
                                                  SizedBox(width: 6),
                                                ] else ...[
                                                ],
                                                Flexible(
                                                  child: Text(
                                                    provider.isLoadingStock ? 'Loading' : 'Current Stock',
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w500,
                                                      color: Colors.white,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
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
                              sizedBoxHT10,
                              BottleInputWidgetUnlo(
                                controller:
                                value1.unloadedFiveGallonBottleController,
                                backgroundColor: redD0CA,
                                bottleImagePath: 'assets/bottleFilled_Img.png',
                                quantityBoxColor: redDFDB,
                                bottleText: value1.filledFiveGallonList.isNotEmpty
                                    ? value1.filledFiveGallonList.first.productName
                                    : 'loading.....',
                                packageImagePath:
                                'assets/icons/package-received.png',
                                bottleType: "FILLED",
                                focusNode: value1.getFocusNodeUnloading(0),
                                fieldIndex: 0,
                                // readOnly: true,
                                onSubmitted: (_) {
                                  print('onSubmitted called for unloading index: 0');
                                  value1.handleEnterKeyUnloading(fieldIndex: 0);
                                },

                                // productId:value1.fiveGallonList.first.productId  ,
                              ),
                              sizedBoxHT10,
                              BottleInputWidgetUnlo(
                                controller:
                                value1.unloadedEmptyFiveGallonBottleController,
                                backgroundColor: redD0CA,
                                bottleImagePath: 'assets/bottleEmpty_Img.png',
                                quantityBoxColor: redDFDB,
                                bottleText: value1.emptyFiveGallonList.isNotEmpty
                                    ? value1.emptyFiveGallonList.first.productName
                                    : 'Loading...',
                                packageImagePath:
                                'assets/icons/package-received.png',
                                bottleType: "EMPTY",
                                focusNode: value1.getFocusNodeUnloading(1),
                                fieldIndex: 1,
                                // readOnly: true,
                                onSubmitted: (_) => value1.handleEnterKeyUnloading(fieldIndex: 1),
                                // productId: '',
                              ),
                              sizedBoxHT15,
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(23),
                                ),
                                child: InkWell(
                                  onTap: value1.toggleDropdown2,
                                  child: Container(
                                    padding: EdgeInsets.all(10),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "Other Products",
                                          fontSize: font20,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        InkWell(
                                          onTap: value1.toggleDropdown2,
                                          child: CircleAvatar(
                                            backgroundColor: whiteFFFF,
                                            radius: 15,
                                            child: Center(
                                              child: Icon(
                                                value1.isDropdownVisible2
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
                              if (value1.isDropdownVisible2)
                                Column(
                                  children: [

                                    ///filled damage bottle .........
                                    sizedBoxHT5,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "5 Gallon Filled Damage Bottle",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("othersFive");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("othersFive")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("othersFive")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("othersFive"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.productCategory == "Five Gallon Filled Damage Bottle")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final damageList = value.unloadedList

                                                          .where((item) => item.productCategory == "Five Gallon Filled Damage Bottle")
                                                          .toList();
                                                      final item = damageList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Five Gallon Filled Damage Bottle", index);
                                                      if (item.additionalController == null && item.productName == "Others") {
                                                        item.additionalController = TextEditingController();
                                                      }
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 2),
                                                        child: damageTextFiled(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          showAdditionalTextField: item.productName == "Others",
                                                          additionalController: item.additionalController,
                                                          additionalHint: 'Type here',
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          readOnly: true,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),

                                                          // productId: item.productId,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    ///empty damage bottle ......... manager
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "5 Gallon Filled Empty Damage Bottle",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("othersFiveEmpty");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("othersFiveEmpty")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("othersFiveEmpty")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("othersFiveEmpty"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.productCategory == "Empty Gallon Damage Bottle")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final damageList = value.unloadedList

                                                          .where((item) => item.productCategory ==  "Empty Gallon Damage Bottle")
                                                          .toList();
                                                      final item = damageList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Empty Gallon Damage Bottle", index);
                                                      if (item.additionalController == null && item.productName == "Others") {
                                                        item.additionalController = TextEditingController();
                                                      }
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 2),
                                                        child: damageTextFiled(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          showAdditionalTextField: item.productName == "Others",
                                                          additionalController: item.additionalController,
                                                          additionalHint: 'Type here',
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          readOnly: true,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),

                                                          // productId: item.productId,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    /// Pet Bottles unloading List.............
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              GestureDetector(
                                                onTap: () => value.toggleItemExpansion("PetBottlesUn",sectionType: "unloaded"),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Pet Bottles",
                                                      style: TextStyle(
                                                        fontSize: font17,
                                                        fontWeight: wt400,
                                                        color: black1111,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        value.toggleItemExpansion("PetBottlesUn",sectionType: "unloaded");
                                                      },
                                                      child: Container(
                                                          height: 33,
                                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(15),
                                                            border: Border.all(color: black1111),
                                                          ),
                                                          child: AnimatedSwitcher(
                                                            duration: const Duration(milliseconds: 300),
                                                            transitionBuilder: (child, animation) {
                                                              return RotationTransition(
                                                                turns: animation,
                                                                child: child,
                                                              );
                                                            },
                                                            child: Icon(
                                                              value.isItemExpanded("PetBottlesUn")
                                                                  ? Icons.keyboard_arrow_up
                                                                  : Icons.keyboard_arrow_down,
                                                              key: ValueKey(value.isItemExpanded("PetBottlesUn")),
                                                              color: black1111,
                                                              size: 20,
                                                            ),
                                                          )
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (value.isItemExpanded("PetBottlesUn"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.productCategory == "Pet Bottles")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.productCategory == "Pet Bottles")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("PetBottles", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath:
                                                          'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                          // productId: item.productId,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    ///Accessories unloaded list......
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Hot & Cool Dispenser",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("hot",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("hot",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("hot",sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("hot",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "Hot&CoolDispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "Hot&CoolDispenser")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Hot&CoolDispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Mini Water Dispenser",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("mini",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("mini",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("mini",sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("mini",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "MiniWaterDispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "MiniWaterDispenser")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("MiniWaterDispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Manual Pump",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Pump",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Pump",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Pump",sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Pump",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "ManualPump")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "ManualPump")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("ManualPump", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Bottle Rack",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Rack",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Rack",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Rack",sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Rack",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "BottleRack")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "BottleRack")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("BottleRack", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Cup Holder",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("cupholder",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("cupholder",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Rack",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("cupholder",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "Cup holder")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "Cup holder")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Cup holder", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    ///Others .........
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Other",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("Other",sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("Other",sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Other",sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("Other",sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName  == "Others")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "Others")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Others", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_upward_outlined,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          // productId: item.productId,
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    /// Serviced Products unloaded list......
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Serviced Products",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("serviced", sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        child: Icon(
                                                          value.isItemExpanded("serviced", sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("serviced", sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("serviced", sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.productName == "Serviced Hot and Cool Dispenser")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final servicedUnloadingList = value.unloadedList
                                                          .where((item) => item.productName == "Serviced Hot and Cool Dispenser")
                                                          .toList();
                                                      final item = servicedUnloadingList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Serviced Hot and Cool Dispenser", index);
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,

                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    /// Service Cooler Section
                                    sizedBoxHT10,
                                    Consumer<StoreManagerWebProvider>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    "Service Cooler",
                                                    style: TextStyle(
                                                      fontSize: font17,
                                                      fontWeight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      value.toggleItemExpansion("service_cooler", sectionType: "unloaded");
                                                    },
                                                    child: Container(
                                                      height: 33,
                                                      padding: EdgeInsets.symmetric(horizontal: 14),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(15),
                                                        border: Border.all(color: black1111),
                                                      ),
                                                      child: Icon(
                                                        value.isItemExpanded("service_cooler", sectionType: "unloaded")
                                                            ? Icons.keyboard_arrow_up
                                                            : Icons.keyboard_arrow_down,
                                                        color: black1111,
                                                        size: 20,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("service_cooler", sectionType: "unloaded"))
                                                Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                                  child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemCount: value.unloadedList
                                                        .where((item) => item.subCategoryName == "Service Cooler")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final serviceCoolerList = value.unloadedList
                                                          .where((item) => item.subCategoryName == "Service Cooler")
                                                          .toList();
                                                      final item = serviceCoolerList[index];
                                                      final focusIndex = value.getFocusIndexForSectionUnloading("Service Cooler", index);

                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidget(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          focusNode: value.getFocusNodeUnloading(focusIndex),
                                                          fieldIndex: focusIndex,
                                                          onSubmitted: (_) => value.handleEnterKeyUnloading(fieldIndex: focusIndex),
                                                          readOnly: true,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],

                                ),
                              sizedBoxHT5,

                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
      ),
    );
  }
}

class SalesExecutiveDropdown extends StatefulWidget {
  const SalesExecutiveDropdown({Key? key}) : super(key: key);

  @override
  State<SalesExecutiveDropdown> createState() => _SalesExecutiveDropdownState();
}
class _SalesExecutiveDropdownState extends State<SalesExecutiveDropdown> {
  final TextEditingController controller = TextEditingController();
  TextEditingController? _fieldController;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        return Autocomplete<String>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (provider.salesExecutiveNames.isEmpty) {
              return ['No sales executives found'];
            }
            if (textEditingValue.text.isEmpty) {
              return provider.salesExecutiveNames;
            }
            return provider.salesExecutiveNames
                .where((String name) => name
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase()))
                .toList();
          },
          displayStringForOption: (String option) => option,
          fieldViewBuilder: (BuildContext context,
              TextEditingController fieldTextEditingController,
              FocusNode fieldFocusNode,
              VoidCallback onFieldSubmitted) {
            _fieldController = fieldTextEditingController;
            return TextField(
              textAlign: TextAlign.left,
              focusNode: fieldFocusNode,
              controller: fieldTextEditingController,
              decoration: InputDecoration(
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                      color: Colors.white, width: 2), // White Border
                ),
                hintText: "Select Sales Executive",
                hintStyle: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),
                suffixIcon: provider.selectedExecutive.isEmpty
                    ? const Icon(Icons.keyboard_arrow_down, color: Colors.grey)
                    : GestureDetector(
                  onTap: () {
                    provider.selectExecutive('');
                    fieldTextEditingController.clear();
                  },
                  child: const Icon(Icons.clear,
                      size: 19, color: Colors.grey),
                ),
              ),
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
            );
          },
          onSelected: (String selection) async{
            provider.selectExecutive(selection);
            // bool isClosed = await provider.isExecutiveClosedToday(provider.selectedExecutiveId);
            // if (isClosed) {
            //   ScaffoldMessenger.of(context).showSnackBar(
            //       SnackBar(content: Text("Executive already closed today"),backgroundColor: Colors.red,)
            //   );
            //   provider.clearExe();
            //   _fieldController?.clear();
            //   return;
            // }
            FocusScope.of(context).unfocus();
          },
          optionsViewBuilder: (BuildContext context,
              AutocompleteOnSelected<String> onSelected,
              Iterable<String> options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  decoration: BoxDecoration(
                    color: Colors.white, // White background
                    borderRadius: BorderRadius.circular(12), // Rounded corners
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return ListTile(
                        title: Text(
                          option,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF545454), // Grey color
                          ),
                        ),
                        onTap: () => onSelected(option),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class RouteSelectionWidget extends StatefulWidget {
  final double width;

  const RouteSelectionWidget({Key? key, required this.width}) : super(key: key);

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}
class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _routesLoaded = false;
  bool isDropdownVisible = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        setState(() {
          _isLoading = true;
        });

        final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegionId ?? "";

        if (userRegion.isNotEmpty) {
          provider.getRoutes(userRegion).then((_) {
            setState(() {
              _routesLoaded = true;
              _isLoading = false;
            });
          });
        }
      }
    });
  }

  void toggleDropdown() {
    setState(() {
      isDropdownVisible = !isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
                  .where((String route) => route
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              // Get the parent Consumer's value
              final parentValue = Provider.of<StoreManagerWebProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Routes",
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                    onTap: () => fieldFocusNode.requestFocus(),
                    child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: grey5454),
                  )
                      : GestureDetector(
                    onTap: () {
                      provider.selectType('');
                      fieldTextEditingController.clear();
                    },
                    child: const Icon(Icons.clear,
                        size: 19, color: grey5454),
                  ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 16),
              );
            },
            onSelected: (String selection) async {
              // bool isClosed = await provider.isRouteClosedToday(selection);
              //
              // if (isClosed) {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //       SnackBar(content: Text("Route already closed today"),backgroundColor: Colors.red,)
              //   );
              //   provider.clearSelection();
              //   return;
              // }
              provider.selectType(selection);
              FocusScope.of(context).unfocus();
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    width: widget.width - 20,
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: widget.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: TextStyle(
                                        fontWeight: wt500,
                                        color: grey5454,fontSize: 16)),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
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
  final Function(String)? onSubmitted; // Add onSubmitted
  final bool readOnly;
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
    this.readOnly = false,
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
                // Image.asset(
                //   packageImagePath,
                //   scale: imageScale,
                //   errorBuilder: (context, error, stackTrace) =>
                //   const Icon(Icons.error),
                // ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      readOnly: readOnly,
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
                          bool isUnloadingSection = controller == provider.unloadedFiveGallonBottleController ||
                              controller == provider.unloadedEmptyFiveGallonBottleController;

                          if (isUnloadingSection) {
                            provider.currentFocusIndexUnloading = fieldIndex!;
                            provider.focusNodesUnloading[fieldIndex!].requestFocus();
                            print('Focus set to unloading index: $fieldIndex');
                          } else {
                            provider.currentFocusIndex = fieldIndex!;
                            provider.focusNodes[fieldIndex!].requestFocus();
                            print('Focus set to loading index: $fieldIndex');
                          }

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
                Container(
                  width: 12,
                  height: 37,
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller ?? TextEditingController(),
                    builder: (context, value, child) {
                      if (readOnly) {
                        return const SizedBox.shrink();
                      }
                      return value.text.isNotEmpty
                          ? IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24),
                        icon: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          controller?.clear();
                        },
                      )
                          : const SizedBox.shrink();
                    },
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
class BottleInputWidgetUnlo extends StatelessWidget {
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
  final Function(String)? onSubmitted; // Add onSubmitted
  final bool readOnly;
  const BottleInputWidgetUnlo({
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
    this.readOnly = false,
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
                // Image.asset(
                //   packageImagePath,
                //   scale: imageScale,
                //   errorBuilder: (context, error, stackTrace) =>
                //   const Icon(Icons.error),
                // ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      readOnly: readOnly,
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
                          bool isUnloadingSection = controller == provider.unloadedFiveGallonBottleController ||
                              controller == provider.unloadedEmptyFiveGallonBottleController;

                          if (isUnloadingSection) {
                            provider.currentFocusIndexUnloading = fieldIndex!;
                            provider.focusNodesUnloading[fieldIndex!].requestFocus();
                            print('Focus set to unloading index: $fieldIndex');
                          } else {
                            provider.currentFocusIndex = fieldIndex!;
                            provider.focusNodes[fieldIndex!].requestFocus();
                            print('Focus set to loading index: $fieldIndex');
                          }

                          provider.notifyListeners();
                        }
                      },
                      onSubmitted: onSubmitted,
                      onChanged: (value) {
                        if (onChanged != null) {
                          onChanged!(value);
                        }

                        if (bottleType == "FILLED") {
                          provider.markManual("FIVE_GALLON_FILLED");
                        } else if (bottleType == "EMPTY") {
                          provider.markManual("FIVE_GALLON_EMPTY");
                        }
                      },
                    ),
                  ),
                ),
                Container(
                  width: 12,
                  height: 37,
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller ?? TextEditingController(),
                    builder: (context, value, child) {
                      if (readOnly) {
                        return const SizedBox.shrink();
                      }
                      return value.text.isNotEmpty
                          ? IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24),
                        icon: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          controller?.clear();
                        },
                      )
                          : const SizedBox.shrink();
                    },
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
  final bool readOnly;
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
    this.readOnly = false,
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
                // Image.asset(
                //   packageImagePath,
                //   scale: imageScale,
                //   errorBuilder: (context, error, stackTrace) =>
                //   const Icon(Icons.error),
                // ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      readOnly: readOnly,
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
                        if (productId != null) {
                          provider.markManual(productId!);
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
                Container(
                  width: 12,
                  height: 37,
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller ?? TextEditingController(),
                    builder: (context, value, child) {
                      if (readOnly) {
                        return const SizedBox.shrink();
                      }
                      return value.text.isNotEmpty
                          ? IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24),
                        icon: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          controller?.clear();
                        },
                      )
                          : const SizedBox.shrink();
                    },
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

class damageTextFiled extends StatelessWidget {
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
  final bool showAdditionalTextField;
  final TextEditingController? additionalController;
  final String? additionalHint;
  final FocusNode? focusNode; // Add focusNode
  final int? fieldIndex; // Add fieldIndex
  final Function(String)? onSubmitted; // Add onSubmitted
  final bool readOnly;
  const damageTextFiled({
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
    this.showAdditionalTextField = false,
    this.additionalController,
    this.additionalHint = 'Type here',
    this.focusNode,
    this.fieldIndex,
    this.onSubmitted,
    this.readOnly = false,

  });

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerWebProvider>(context);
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
                if (showAdditionalTextField)
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 200,
                      minHeight: 40,
                      maxHeight: 50,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: additionalController,
                            focusNode: focusNode,
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              hintText: additionalHint,
                              hintStyle: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: BorderSide(color: Colors.grey[400]!),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: BorderSide(color: Colors.grey[400]!),
                              ),
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                            ),
                            style: const TextStyle(fontSize: 14),
                            onSubmitted: onSubmitted,
                            onTap: () {
                              print('Manual tap on field index: $fieldIndex');
                              if (fieldIndex != null) {
                                final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                provider.setFocusToIndex(fieldIndex!, isUnloading: true);
                              }
                            },
                          ),

                        ),
                      ],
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
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      readOnly: readOnly,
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
                      onTap: () {
                        if (fieldIndex != null) {
                          final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);

                          provider.setFocusToIndex(fieldIndex!, isUnloading: true);
                        }
                      },
                      onSubmitted: onSubmitted,
                      style: const TextStyle(fontSize: 14),
                      onChanged: (value) {
                        if (onChanged != null) {
                          onChanged!(value);
                        }
                      },
                    ),
                  ),
                ),
                Container(
                  width: 12,
                  height: 37,
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: controller ?? TextEditingController(),
                    builder: (context, value, child) {
                      if (readOnly) {
                        return const SizedBox.shrink();
                      }
                      return value.text.isNotEmpty
                          ? IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24),
                        icon: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          controller?.clear();
                        },
                      )
                          : const SizedBox.shrink();
                    },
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

// -------------------------------------------------------------
// ⚠️ ALERT BOX: PENDING STOCK TRANSFER EXISTS (RED WARNING THEME)
// -------------------------------------------------------------
class AlertBox_PendingTransferExists extends StatelessWidget {
  final String targetName;
  final String staffType;

  const AlertBox_PendingTransferExists({
    super.key,
    required this.targetName,
    required this.staffType,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return AlertDialog(
      backgroundColor: whiteFFFF,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔴 1. Red Warning Icon with Soft Glow Ring
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2), // Soft Rose
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFECACA),
                  width: 3,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFDC2626), // Deep Crimson Red
                  size: 42,
                ),
              ),
            ),
            const SizedBox(height: 18),

            // 🏷️ 2. Alert Title
            const Text_Widget(
              text: 'Transfer Already Pending!',
              fontSize: 18,
              fontweight: FontWeight.w700,
              color: Color(0xFF1E293B), // Dark Slate
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),

            // 🚨 3. Highlighted Warning Card (Route/Executive & PENDING badge)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2), // Light Red
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFFCA5A5), // Rose border
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        staffType == 'Sales Executive'
                            ? Icons.person_rounded
                            : Icons.local_shipping_rounded,
                        size: 20,
                        color: const Color(0xFFDC2626),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text_Widget(
                          text: targetName,
                          fontSize: 15,
                          fontweight: FontWeight.w700,
                          color: const Color(0xFF991B1B), // Dark Red
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFEF4444),
                            width: 0.8,
                          ),
                        ),
                        child: const Text_Widget(
                          text: 'PENDING',
                          fontSize: 10,
                          fontweight: FontWeight.w800,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text_Widget(
                    text: 'A transfer is already pending for today',
                    fontSize: 12,
                    fontweight: FontWeight.w500,
                    color: Color(0xFF991B1B),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ℹ️ 4. Clear Instructions
            const Text_Widget(
              text:
              'Please approve or complete the pending transfer before adding a new one.',
              fontSize: 13,
              fontweight: FontWeight.w500,
              color: Color(0xFF475569), // Crisp Dark Text
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // 🔴 5. Red Action Button
            InkWell(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: 44,
                width: width > 500 ? 160 : width / 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xFFDC2626), // Warning Red
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFDC2626).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text_Widget(
                    text: 'Got It',
                    fontSize: 14,
                    fontweight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
