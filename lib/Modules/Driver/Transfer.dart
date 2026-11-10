 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/TransferPreviewScreen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Driver/views/stockTransferScreen/TransferPreviewDriver.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../Admin(web)/models/adminModels.dart';
import '../Store Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../Store Operator/modals/class.dart';
import '../store manager (Web)/Controllers/store_manager_web_controller.dart';

class Transfer extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  String userRegionId;
  String userRegion;
  String userRouteId;
  String userDesignation;
  Transfer(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
        required this.userRoute,
        required this.userRegionId,
        required this.userRegion,
        required this.userRouteId,
        required this.userDesignation,
      });

  @override
  Widget build(BuildContext context) {
   final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Consumer<DriverProvider>(
        builder: (context1, value, child) {
          List<LoadedClass> petBottlesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Pet Bottles")
              .toList();

          List<LoadedClass> accessoriesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
              .toList();
          // for(var item in value.loadingList) {
          //   print("Product: ${item.productName} | Category: '${item.productCategory}'");
          // }

          return Scaffold(
            appBar: Appbar_Widget(
              title: 'Stock Transfer',
              onBackPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                String? driverRouteId = prefs.getString('driverrouteId') ?? '';
                callNextReplacement(NavBarScreen_Driver(userName: addedByName,userId: addedById,userPhone: addedByPhone,
                  userRouteNumber: userRoute, userRegionId: userRegionId, userRegion: userRegion, userDesignation: userDesignation, userRouteId:driverRouteId,), context);
              },
              height: height / 12.7,
            ),
            backgroundColor: whiteF7F7,
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Column(children: [
                    sizedBoxHT5,
              
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
              
                        Expanded(
                          child: GestureDetector(
                            onTap: () => value.selectStaffType('Route'),
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: value.staffType == 'Route'
                                    ? const Color(0xFF008ED0)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.12),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'Route',
                                  style: TextStyle(
                                    color: value.staffType == 'Route'
                                        ? Colors.white
                                        : const Color(0xFF111111),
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
                            onTap: () => value.selectStaffType('Sales Executive'),
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: value.staffType == 'Sales Executive'
                                    ? const Color(0xFF008ED0)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.12),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'Sales Executive',
                                  style: TextStyle(
                                    color: value.staffType == 'Sales Executive'
                                        ? Colors.white
                                        : const Color(0xFF111111),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
              
                      ],
                    ),
              
                    //Route DropDown
                    sizedBoxHT8,
                    value.staffType == 'Sales Executive'
                        ? SalesExecutiveDropdown()
                        : RouteSelectionWidget(width: width, routeNumber:userRoute,),
              
                    // staff selection...........
              
                      sizedBoxHT20,
                      if (value.selectedRoute != '' || value.staffType != '') ...[
                        // SpecialOrderRequestForStoreOperator(
                        //   backgroundColor: whiteFFFF,
                        //   itemBackgroundColor: whiteF7F7,
                        // ),
                        Row(
                          children: [
                            InkWell(
                              child: const Icon(
                                CupertinoIcons.arrow_up_circle_fill,
                                color: Colors.green,
                              ),
                              onTap: () {
                                // value. getAllProducts();
                              },
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Loading',
                              fontSize: font22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        BottleInputWidget(
                          controller: value.loadingFiveGallonBottleController,
                          backgroundColor: greenFFBA,
                          bottleImagePath: 'assets/bottleFilled_Img.png',
                          quantityBoxColor: greenFFD9,
                          bottleText: value.fiveGallonList.isNotEmpty
                              ? value.fiveGallonList.first.productName
                              : 'loading.....',
                          packageImagePath: 'assets/icons/package-received.png',
                          bottleType: "FILLED",
                          // productId:value.fiveGallonList.first.productId  ,
                        ),
              
                        sizedBoxHT10,
                        BottleInputWidget(
                          controller: value.loadedEmptyFiveGallonBottleController,
                          backgroundColor: greenFFBA,
                          bottleImagePath: 'assets/bottleEmpty_Img.png',
                          quantityBoxColor: greenFFD9,
                          bottleText: value.emptyFiveGallonList.isNotEmpty
                              ? value.emptyFiveGallonList.first.productName
                              : 'Loading...',
                          packageImagePath: 'assets/icons/package-received.png',
                          bottleType: "EMPTY",
                          // productId: '',
                        ),
                        sizedBoxHT20,
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(23),
                          ),
                          child: InkWell(
                            onTap: value.toggleDropdown,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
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
                                    onTap: value.toggleDropdown,
                                    child: CircleAvatar(
                                      backgroundColor: whiteFFFF,
                                      radius: 15,
                                      child: Center(
                                        child: Icon(
                                          value.isDropdownVisible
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
                        if (value.isDropdownVisible)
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
                                  List<LoadedClass> petBottlesLoadingList = value
                                      .loadingList
                                      .where((item) =>
                                  item.productCategory == "Pet Bottles")
                                      .toList();
                                  final item = petBottlesLoadingList[index];
              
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
                                  final item = accessoriesLoadingList[index];
              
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
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        const SizedBox(
                          height: 25,
                        ),
              
                      ],
                    ]),
                  ),
                ),
            ),

              bottomNavigationBar: value.selectedRoute != '' || value.staffType != ''
                  ?   value.isValidating
          ? SafeArea(child: Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5)))
              : SafeArea(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: PrimaryButton_Widget(
                    text: 'Continue',
                    onPressed: ()async {
                      final provider = Provider.of<DriverProvider>(context, listen: false);
                      bool isStockValid = await provider.validateAllStocksBeforeContinue(context);
                      if (!isStockValid) {
                        return;
                      }
                      // Check if staffType is selected
                      if (value.staffType.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select Route or Executive"),
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                
                      if (value.selectedRoute.isEmpty &&
                          value.selectedExecutive.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select assigned values"),
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      if ((value.staffType == 'Sales Executive' && value.selectedExecutive.isEmpty) ||
                          (value.staffType == 'Route' && value.selectedRoute.isEmpty)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select assigned values"),
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      // -------------------------------------------------------------
                      // 🛑 FIRST CHECK: PENDING STOCK TRANSFER CHECK
                      // -------------------------------------------------------------
                      bool hasPending = await provider.checkTodayPendingStockTransferExists();
                      if (hasPending) {

                        String targetName = provider.pendingTransferTargetName.isNotEmpty
                            ? provider.pendingTransferTargetName
                            : (value.staffType == 'Sales Executive'
                            ? (value.selectedExecutive.isNotEmpty
                            ? value.selectedExecutive
                            : 'Sales Executive')
                            : (value.selectedRoute.isNotEmpty
                            ? "Route ${value.selectedRoute}"
                            : "Route"));


                        String effectiveStaffType = provider.pendingTransferTargetName.toLowerCase().contains('route')
                            ? 'Route'
                            : value.staffType;

                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertBox_PendingTransferExists(
                              targetName: targetName,
                              staffType: effectiveStaffType,
                              message: provider.pendingTransferMessage.isNotEmpty
                                  ? provider.pendingTransferMessage
                                  : null,
                            );
                          },
                        );
                        return; // ⛔ STOP HERE!
                      }
                      bool hasAtLeastOneCount = false;
                
                      if ((int.tryParse(
                          value.loadingFiveGallonBottleController.text) ??
                          0) >
                          0) {
                        hasAtLeastOneCount = true;
                      }
                
                      if ((int.tryParse(value
                          .loadedEmptyFiveGallonBottleController.text) ??
                          0) >
                          0) {
                        hasAtLeastOneCount = true;
                      }
                
                      if ((int.tryParse(value
                          .unloadedFiveGallonBottleController.text) ??
                          0) >
                          0) {
                        hasAtLeastOneCount = true;
                      }
                
                      if ((int.tryParse(value
                          .unloadedEmptyFiveGallonBottleController
                          .text) ??
                          0) >
                          0) {
                        hasAtLeastOneCount = true;
                      }
                
                      for (var item in value.loadingList) {
                        if ((int.tryParse(item.controller.text) ?? 0) > 0) {
                          hasAtLeastOneCount = true;
                          break;
                        }
                      }
                
                      if (!hasAtLeastOneCount) {
                        for (var item in value.unloadedList) {
                          if ((int.tryParse(item.controller.text) ?? 0) > 0) {
                            hasAtLeastOneCount = true;
                            break;
                          }
                        }
                      }
                
                      if (hasAtLeastOneCount) {
                        List<Map<String, dynamic>> loadedPetBottleData = value
                            .loadingList
                            .where((item) =>
                        item.productCategory == "Pet Bottles" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity':
                          int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Pet Bottles',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                
                        List<Map<String, dynamic>> loadedAccessoriesData = value
                            .loadingList
                            .where((item) =>
                        item.productCategory == "Accessories" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity':
                          int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Accessories',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                
                        List<Map<String, dynamic>> unloadedPetBottleData = value
                            .unloadedList
                            .where((item) =>
                        item.productCategory == "Pet Bottles" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity':
                          int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Pet Bottles',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                
                        List<Map<String, dynamic>> unloadedAccessoriesData = value
                            .unloadedList
                            .where((item) =>
                        item.productCategory == "Accessories" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity':
                          int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Accessories',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                        List<Map<String, dynamic>> loadedOthersData = value.loadingList
                            .where((item) =>
                        item.productCategory == "Others" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity': int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Others',
                          'productId': item.productId ?? '',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                
                        List<Map<String, dynamic>> unloadedOthersData = value.unloadedList
                            .where((item) =>
                        item.productCategory == "Others" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity': int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Others',
                          'productId': item.productId ?? '',
                          'productImage': item.productImage,
                          'ITEM_CODE': item.itemCode,
                        })
                            .toList();
                
                        Map<String, dynamic> otherProducts =
                        provider.stockTransferData?.otherProducts != null
                            ? Map<String, dynamic>.from(provider
                            .stockTransferData!
                            .otherProducts as Map<String, dynamic>)
                            : {};
                
                
                        otherProducts['LOADED'] = [
                          ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
                              .where((product) =>
                          product is Map &&
                              product['productCategory']?.toString() !=
                                  'Pet Bottles' &&
                              product['productCategory']?.toString() !=
                                  'Accessories')
                              .toList(),
                          ...loadedPetBottleData,
                          ...loadedAccessoriesData,
                          ...loadedOthersData,
                        ];
                
                
                        otherProducts['UNLOADED'] = [
                          ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
                              .where((product) =>
                          product is Map &&
                              product['productCategory']?.toString() !=
                                  'Pet Bottles' &&
                              product['productCategory']?.toString() !=
                                  'Accessories')
                              .toList(),
                          ...unloadedPetBottleData,
                          ...unloadedAccessoriesData,
                          ...unloadedOthersData,
                        ];
                
                
                        provider.updateStockTransferData(StockTransferClass(
                          fiveGallonBottle: int.tryParse(
                              value.loadingFiveGallonBottleController.text) ??
                              0,
                          emptyFiveGallonBottle: int.tryParse(value
                              .loadedEmptyFiveGallonBottleController.text) ??
                              0,
                          unloadedFiveGallonBottle: int.tryParse(value
                              .unloadedFiveGallonBottleController.text) ??
                              0,
                          unloadedEmptyFiveGallonBottle: int.tryParse(value
                              .unloadedEmptyFiveGallonBottleController
                              .text) ??
                              0,
                          otherProducts: otherProducts,
                        ));
                        provider.calculateAndUpdateRemainingStock();
                
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => TransferpreviewScreen(

                                    addedByName: addedByName,
                                    addedById: addedById,
                                    addedByPhone: addedByPhone,
                                    userRoute: userRoute,
                                    userRegionId: userRegionId,
                                    userRegion: userRegion,
                                    userDesignation: userDesignation,
                                    userRouteId: userRouteId)));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please enter at least one Stock"),
                            duration: Duration(seconds: 3),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  height: height / 18,
                  width: 365,
                ),
                            ),
              )
                : null,
          );
        });
  }
}




class SalesExecutiveDropdown extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  SalesExecutiveDropdown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Consumer<DriverProvider>(
      builder: (context, provider, child) {
        String regionId = provider.currentStaffDetails?.staffRegionId ?? '';

        print("Current regionId: $regionId");
        List<StaffDetailsClass> salesExecutives =
            provider.regionSalesExecutives[regionId] ?? [];
        print("Sales executives for $regionId: ${salesExecutives.length}");
        for (var exec in salesExecutives) {
          print("Executive: ${exec.staffName}");
        }
        List<String> executiveNames =
        salesExecutives.map((exec) => exec.staffName).toList();

        if (executiveNames.isEmpty) {
          executiveNames = ['No sales executives found'];
        }

        return Container(
          decoration: BoxDecoration(
            color: Colors.white, // Replaced whiteFFFF
            borderRadius: BorderRadius.circular(14),
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (executiveNames.isEmpty) {
                return ['No sales executives found'];
              }
              return executiveNames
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
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Sales Executive",
                  hintStyle: const TextStyle(
                    color: Colors.black, 
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
            //       suffixIcon: provider.selectedExecutiveForStock.isEmpty
            //           ? GestureDetector(
            //         onTap: () async {
            //           fieldFocusNode.requestFocus();
            //         },
            //         child: const Icon(Icons.keyboard_arrow_down,
            //             color: Colors.grey),
            //       )
            //           : GestureDetector(
            //         onTap: () {
            //           print("Clearing selected executive");
            //           provider.selectExecutive('');
            //           fieldTextEditingController.clear();
            //         },
            //         child: const Icon(Icons.clear,
            //             size: 19, color: Colors.grey),
            //       ),
            //     ),
            //     style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
            //   );
            // },
                  suffixIcon: provider.selectedExecutiveForStock.isEmpty
                      ? GestureDetector(
                    onTap: () async {
                      if (fieldFocusNode.hasFocus) {
                        fieldFocusNode.unfocus();
                      } else {
                        fieldFocusNode.requestFocus();
                      }
                    },
                    child: const Icon(Icons.keyboard_arrow_down,
                        color: Colors.grey),
                  )
                      : GestureDetector(
                    onTap: () {
                      print("Clearing selected executive");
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
            onSelected: (String selection) {
              provider.selectExecutive(selection);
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
                    width: width - 20,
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
                            width: width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black.withOpacity(0.67))),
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
          ),
        );
      },
    );
  }
}

class RouteSelectionWidget extends StatefulWidget {
  final double width;
  final String routeNumber;

  const RouteSelectionWidget({
    Key? key,
    required this.width,
    required this.routeNumber,
  }) : super(key: key);

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}

class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _routesLoaded = false;
  String? _savedRoute;

  @override
  void initState() {
    super.initState();
    _loadSavedRoute();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider = Provider.of<DriverProvider>(context, listen: false);
        String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
        if (userRegion.isNotEmpty) {
          provider.loadRoutesForRegion(userRegion);
          _routesLoaded = true;
        }
      }
    });
  }
  _loadSavedRoute() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedRoute = prefs.getString('route') ?? '';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<DriverProvider>(
        builder: (context, provider, child) {

          List<String> filteredRoutes = provider.assignedRoutes
              .where((route) => route != (_savedRoute ?? ''))
              .toList();

          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (filteredRoutes.isEmpty) {
                return ['No other routes available'];
              }
              return filteredRoutes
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
              final parentValue = Provider.of<DriverProvider>(context, listen: false);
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
                    onTap: () {
                      if (fieldFocusNode.hasFocus) {
                        fieldFocusNode.unfocus();
                      } else {
                        fieldFocusNode.requestFocus();
                      }
                    },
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
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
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
                                        color: grey5454)),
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
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DriverProvider>(context, listen: false);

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
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DriverProvider>(context, listen: false);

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
 // ⚠️ ALERT BOX: PENDING STOCK TRANSFER EXISTS (DRIVER)
 // -------------------------------------------------------------
 // -------------------------------------------------------------
 // ⚠️ ALERT BOX: PENDING STOCK TRANSFER EXISTS
 // -------------------------------------------------------------
 class AlertBox_PendingTransferExists extends StatelessWidget {
   final String targetName;
   final String staffType;
   final String? message;

   const AlertBox_PendingTransferExists({
     super.key,
     required this.targetName,
     required this.staffType,
     this.message,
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
             // 🔴 1. Red Warning Circle with Amber Icon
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
                   color: Color(0xFFDC2626), // Crimson Red
                   size: 42,
                 ),
               ),
             ),
             const SizedBox(height: 18),

             // 🛑 2. Bold Title
             const Text_Widget(
               text: 'Transfer Already Pending!',
               fontSize: 18,
               fontweight: FontWeight.w700,
               color: Color(0xFF1E293B),
               textAlign: TextAlign.center,
             ),
             const SizedBox(height: 14),

             // 📦 3. Target Route / Executive Card
             Container(
               width: double.infinity,
               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
               decoration: BoxDecoration(
                 color: const Color(0xFFFEF2F2),
                 borderRadius: BorderRadius.circular(14),
                 border: Border.all(
                   color: const Color(0xFFFCA5A5),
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
                           color: const Color(0xFF991B1B),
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

             // ℹ️ 4. Description Message
             Text_Widget(
               text: message != null && message!.isNotEmpty
                   ? message!
                   : 'Please approve or complete the pending transfer before adding a new one.',
               fontSize: 13,
               fontweight: FontWeight.w500,
               color: const Color(0xFF475569),
               textAlign: TextAlign.center,
             ),
             const SizedBox(height: 24),

             // 🔘 5. Action Button
             InkWell(
               onTap: () => Navigator.pop(context),
               child: Container(
                 height: 44,
                 width: width > 500 ? 160 : width / 3,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(10),
                   color: const Color(0xFFDC2626),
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