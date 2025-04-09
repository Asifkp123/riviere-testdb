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

import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../Store Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../Store Operator/modals/class.dart';

class Transfer extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  Transfer(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final List<ValueNotifier<int>> counters =
        List.generate(4, (_) => ValueNotifier<int>(0));
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    TextEditingController routeController = TextEditingController();
    return Consumer<DriverProvider>(builder: (context1, value, child) {
      List<LoadedClass> petBottlesLoadingList = value.loadingList
          .where((item) => item.productCategory == "Pet Bottles")
          .toList();

      List<LoadedClass> accessoriesLoadingList = value.loadingList
          .where((item) => item.productCategory == "Accessories")
          .toList();

      List<UnloadedClass> petBottlesUnloadedList = value.unloadedList
          .where((item) => item.productCategory == "Pet Bottles")
          .toList();

      List<UnloadedClass> accessoriesUnloadedList = value.unloadedList
          .where((item) => item.productCategory == "Accessories")
          .toList();

      return Scaffold(
          appBar: Appbar_Widget(
                    title: 'Stock Transfer',
                    onBackPressed: () {
                     callNextReplacement(NavBarScreen_Driver(userName: addedByName,userId: addedById,userPhone: addedByPhone,
                       userRouteNumber: '', userRegionId: '', userRegion: '', userDesignation: '',), context);
                    },
                    height: height / 12.7,
                  ),
        backgroundColor: whiteF7F7,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(children: [


              //Route DropDown
              sizedBoxHT8,
              Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:
                    Consumer<AdminProvider>(builder: (context4, value5, child) {
                  return Consumer<DriverProvider>(
                      builder: (context2, value1, child) {
                    return Consumer<DriverProvider>(
                      builder: (context, provider, child) {
                        return Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            if (value1.assignedRoutes.isEmpty) {
                              return ['No assigned routes'];
                            }
                            return value1.assignedRoutes
                                .where((String route) => route
                                    .toLowerCase()
                                    .contains(
                                        textEditingValue.text.toLowerCase()))
                                .toList();
                          },
                          displayStringForOption: (String option) => option,
                          fieldViewBuilder: (BuildContext context,
                              TextEditingController fieldTextEditingController,
                              FocusNode fieldFocusNode,
                              VoidCallback onFieldSubmitted) {
                            routeController = fieldTextEditingController;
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
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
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
                                suffixIcon: value1.selected.isEmpty
                                    ? GestureDetector(
                                        onTap: () async {
                                          //  provider.getRoutes();
                                          // await provider.getAllProducts();
                                          fieldFocusNode.requestFocus();
                                        },
                                        child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            color: grey5454),
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          value1.selectType('');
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
                                  width: width - 20,
                                  height: 200,
                                  child: ListView.builder(
                                    padding: const EdgeInsets.all(10.0),
                                    itemCount: options.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final String option =
                                          options.elementAt(index);

                                      return GestureDetector(
                                        onTap: () {
                                          onSelected(option);
                                        },
                                        child: Container(
                                          color: Colors.white,
                                          height: 50,
                                          width: width - 30,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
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
                    );
                  });
                }),
              ),
              if (value.selectedRoute  != '') ...[
              sizedBoxHT5,
              Row(
                children: [
                  InkWell(
                    child: Icon(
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
                // productId:value.fiveGallonList.first.productId  ,
              ),

              sizedBoxHT10,
              BottleInputWidget(
                controller: value.loadedEmptyFiveGallonBottleController,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
              sizedBoxHT20,
              InkWell(
                onTap: value.toggleDropdown,
                child: Container(
                  padding: EdgeInsets.only(bottom: 10),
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
                            .where(
                                (item) => item.productCategory == "Pet Bottles")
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
                            // productId: item.productId,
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
                            // productId: item.productId,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              SizedBox(
                height: 25,
              ),
              Divider(),
              SizedBox(
                height: 25,
              ),
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_down_circle_fill,
                  ),
                  sizedBoxWT10,
                  Text_Widget(
                    text: 'Unloading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT15,
              BottleInputWidget(
                controller: value.unloadedFiveGallonBottleController,
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: value.fiveGallonList.isNotEmpty
                    ? value.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: value.fiveGallonList.first.productId,
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value.unloadedEmptyFiveGallonBottleController,
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
              sizedBoxHT10,
              InkWell(
                onTap: value.toggleDropdown2,
                child: Container(
                  padding: EdgeInsets.only(bottom: 10),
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
                        onTap: value.toggleDropdown2,
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 15,
                          child: Center(
                            child: Icon(
                              value.isDropdownVisible2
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
              if (value.isDropdownVisible2)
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
                      itemCount: petBottlesUnloadedList.length,
                      itemBuilder: (context, index) {
                        final item = petBottlesUnloadedList[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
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
                      itemCount: accessoriesUnloadedList.length,
                      itemBuilder: (context, index) {
                        final item = accessoriesUnloadedList[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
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
                          ),
                        );
                      },
                    ),
                  ],
                ),
              sizedBoxHT40,
            ]]),
          ),
        ),

        bottomNavigationBar: value.selectedRoute != '' || value.staffType != ''
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: PrimaryButton_Widget(
                  text: 'Continue',
                  onPressed: () {
                    final provider =
                        Provider.of<DriverProvider>(context, listen: false);

                    // // Check if staffType is selected
                    // if (value.staffType.isEmpty) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     SnackBar(
                    //       content: Text("Please select a type"),
                    //       duration: Duration(seconds: 3),
                    //       backgroundColor: Colors.red,
                    //     ),
                    //   );
                    //   return;
                    // }

                    // if (value.selectedRoute.isEmpty &&
                    //     value.selectedExecutive.isEmpty) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     SnackBar(
                    //       content: Text("Please select assigned values"),
                    //       duration: Duration(seconds: 3),
                    //       backgroundColor: Colors.red,
                    //     ),
                    //   );
                    //   return;
                    // }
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

                    // Check unloaded pet bottles and accessories
                    if (!hasAtLeastOneCount) {
                      for (var item in value.unloadedList) {
                        if ((int.tryParse(item.controller.text) ?? 0) > 0) {
                          hasAtLeastOneCount = true;
                          break;
                        }
                      }
                    }

                    if (hasAtLeastOneCount) {
                      // Process loaded pet bottles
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
                              })
                          .toList();

                      // Process loaded accessories - only if they have quantity > 0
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
                              })
                          .toList();

                      // Process unloaded pet bottles - only if they have quantity > 0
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
                              })
                          .toList();

                      // Create or update the otherProducts map
                      Map<String, dynamic> otherProducts =
                          provider.stockTransferData?.otherProducts != null
                              ? Map<String, dynamic>.from(provider
                                  .stockTransferData!
                                  .otherProducts as Map<String, dynamic>)
                              : {};

                      // Update the LOADED list in otherProducts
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
                      ];

                      // Update the UNLOADED list in otherProducts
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
                      ];

                      // Update the stock transfer data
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

                      // Navigator.pushReplacement(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (_) => StockTransferDetailPage(
                      //             addedByName: addedByName,
                      //             addedById: addedById,
                      //             addedByPhone: addedByPhone)));
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => TransferpreviewScreen(
                                  addedByName: addedByName,
                                  addedById: addedById,
                                  addedByPhone: addedByPhone)));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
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
              )
            : null,
        // bottomNavigationBar: value.selectedRoute != '' || value.staffType  != ''
        //     ? Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        //   child: PrimaryButton_Widget(
        //     text: 'Continue',
        //     onPressed: () {
        //
        //       final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
        //
        //
        //       bool hasAtLeastOneCount = false;
        //
        //
        //       if ((int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0) > 0) {
        //         hasAtLeastOneCount = true;
        //       }
        //
        //
        //       if ((int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
        //         hasAtLeastOneCount = true;
        //       }
        //
        //
        //       if ((int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0) > 0) {
        //         hasAtLeastOneCount = true;
        //       }
        //
        //
        //       if ((int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
        //         hasAtLeastOneCount = true;
        //       }
        //
        //
        //       for (var item in value.loadingList) {
        //         if ((int.tryParse(item.controller.text) ?? 0) > 0) {
        //           hasAtLeastOneCount = true;
        //           break;
        //         }
        //       }
        //
        //       // Check unloaded pet bottles and accessories
        //       if (!hasAtLeastOneCount) {
        //         for (var item in value.unloadedList) {
        //           if ((int.tryParse(item.controller.text) ?? 0) > 0) {
        //             hasAtLeastOneCount = true;
        //             break;
        //           }
        //         }
        //       }
        //
        //       if (hasAtLeastOneCount) {
        //         // Process loaded pet bottles
        //         List<Map<String, dynamic>> loadedPetBottleData = value.loadingList
        //             .where((item) => item.productCategory == "Pet Bottles" &&
        //             (int.tryParse(item.controller.text) ?? 0) > 0)
        //             .map((item) => {
        //           'productName': item.productName,
        //           'quantity': int.tryParse(item.controller.text) ?? 0,
        //           'productCategory': 'Pet Bottles',
        //         })
        //             .toList();
        //
        //         // Process loaded accessories - only if they have quantity > 0
        //         List<Map<String, dynamic>> loadedAccessoriesData = value.loadingList
        //             .where((item) => item.productCategory == "Accessories" &&
        //             (int.tryParse(item.controller.text) ?? 0) > 0)
        //             .map((item) => {
        //           'productName': item.productName,
        //           'quantity': int.tryParse(item.controller.text) ?? 0,
        //           'productCategory': 'Accessories',
        //         })
        //             .toList();
        //
        //         // Process unloaded pet bottles - only if they have quantity > 0
        //         List<Map<String, dynamic>> unloadedPetBottleData = value.unloadedList
        //             .where((item) => item.productCategory == "Pet Bottles" &&
        //             (int.tryParse(item.controller.text) ?? 0) > 0)
        //             .map((item) => {
        //           'productName': item.productName,
        //           'quantity': int.tryParse(item.controller.text) ?? 0,
        //           'productCategory': 'Pet Bottles',
        //         })
        //             .toList();
        //
        //         List<Map<String, dynamic>> unloadedAccessoriesData = value.unloadedList
        //             .where((item) => item.productCategory == "Accessories" &&
        //             (int.tryParse(item.controller.text) ?? 0) > 0)
        //             .map((item) => {
        //           'productName': item.productName,
        //           'quantity': int.tryParse(item.controller.text) ?? 0,
        //           'productCategory': 'Accessories',
        //         })
        //             .toList();
        //
        //         // Create or update the otherProducts map
        //         Map<String, dynamic> otherProducts =
        //         provider.stockTransferData?.otherProducts != null
        //             ? Map<String, dynamic>.from(provider.stockTransferData!.otherProducts as Map<String, dynamic>)
        //             : {};
        //
        //         // Update the LOADED list in otherProducts
        //         otherProducts['LOADED'] = [
        //           ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
        //               .where((product) =>
        //           product is Map &&
        //               product['productCategory']?.toString() != 'Pet Bottles' &&
        //               product['productCategory']?.toString() != 'Accessories')
        //               .toList(),
        //           ...loadedPetBottleData,
        //           ...loadedAccessoriesData,
        //         ];
        //
        //         // Update the UNLOADED list in otherProducts
        //         otherProducts['UNLOADED'] = [
        //           ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
        //               .where((product) =>
        //           product is Map &&
        //               product['productCategory']?.toString() != 'Pet Bottles' &&
        //               product['productCategory']?.toString() != 'Accessories')
        //               .toList(),
        //           ...unloadedPetBottleData,
        //           ...unloadedAccessoriesData,
        //         ];
        //
        //         // Update the stock transfer data
        //         provider.updateStockTransferData(StockTransferClass(
        //           fiveGallonBottle: int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0,
        //           emptyFiveGallonBottle: int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0,
        //           unloadedFiveGallonBottle: int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0,
        //           unloadedEmptyFiveGallonBottle: int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0,
        //           otherProducts: otherProducts,
        //         ));
        //         provider.calculateAndUpdateRemainingStock();
        //
        //         Navigator.pushReplacement(
        //             context,
        //             MaterialPageRoute(
        //                 builder: (_) => StockTransferDetailPage(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,)));
        //       } else {
        //
        //         ScaffoldMessenger.of(context).showSnackBar(
        //           SnackBar(
        //             content: Text("Please enter at least one Stock"),
        //             duration: Duration(seconds: 3),
        //             backgroundColor: Colors.red,
        //           ),
        //         );
        //       }
        //     },
        //     height: height / 18,
        //     width: 365,
        //   ),
        // )
        //     : null,
      );
    });

    // return Consumer<DriverProvider>(
    //     builder: (context1,value,child) {
    //       List<LoadedClass> petBottlesLoadingList = value.loadingList
    //           .where((item) => item.productCategory == "Pet Bottles")
    //           .toList();
    //
    //       List<LoadedClass> accessoriesLoadingList = value.loadingList
    //           .where((item) => item.productCategory == "Accessories")
    //           .toList();
    //
    //       List<UnloadedClass> petBottlesUnloadedList = value.unloadedList
    //           .where((item) => item.productCategory == "Pet Bottles")
    //           .toList();
    //
    //       List<UnloadedClass>  accessoriesUnloadedList = value.unloadedList
    //           .where((item) => item.productCategory == "Accessories")
    //           .toList();
    //
    //       return Scaffold(
    //         appBar: Appbar_Widget(
    //           title: 'Stock Transfer',
    //           onBackPressed: () {
    //            callNextReplacement(NavBarScreen_Driver(userName: addedByName,userId: addedById,userPhone: addedByPhone,), context);
    //           },
    //           height: height / 12.7,
    //         ),
    //         backgroundColor: whiteF7F7,
    //         body: Consumer<DriverProvider>(
    //           builder: (context8,driver,child) {
    //             return SingleChildScrollView(
    //               child: Padding(
    //                 padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
    //                 child: Column(children: [
    //                   sizedBoxHT5,
    //                   Align(
    //                     alignment: Alignment.centerLeft,
    //                     child: Text_Widget(
    //                       text: "Routes",
    //                       fontSize: 12,
    //                       fontweight: wt400,
    //                       color: grey5454,
    //                     ),
    //                   ),
    //
    //                   //Route DropDown
    //                   sizedBoxHT8,
    //                   Container(
    //                     decoration: BoxDecoration(
    //                       color: whiteFFFF,
    //                       borderRadius: BorderRadius.circular(14),
    //                     ),
    //                     child: Consumer<AdminProvider>(
    //                       builder: (context4,value5,child) {
    //                         return Consumer<DriverProvider>(
    //                           builder: (context2,value1,child) {
    //                             return Consumer<DriverProvider>(
    //                               builder: (context, provider, child) {
    //                                 return Autocomplete<String>(
    //                                   optionsBuilder: (TextEditingValue textEditingValue) {
    //                                     if (value1.assignedRoutes.isEmpty) {
    //                                       return ['No assigned routes'];
    //                                     }
    //                                     return value1.assignedRoutes.where((String route) =>
    //                                         route.toLowerCase().contains(textEditingValue.text.toLowerCase()))
    //                                         .toList();
    //                                   },
    //
    //                                   displayStringForOption: (String option) => option,
    //                                   fieldViewBuilder: (BuildContext context,
    //                                       TextEditingController fieldTextEditingController,
    //                                       FocusNode fieldFocusNode,
    //                                       VoidCallback onFieldSubmitted) {
    //                                     routeController = fieldTextEditingController;
    //                                     return TextField(
    //                                       textAlign: TextAlign.left,
    //                                       focusNode: fieldFocusNode,
    //                                       controller: fieldTextEditingController,
    //                                       onTap: () {
    //                                         if (fieldTextEditingController.text.isEmpty) {
    //                                           fieldFocusNode.requestFocus();
    //                                         }
    //                                       },
    //                                       decoration: InputDecoration(
    //                                         contentPadding: const EdgeInsets.symmetric(
    //                                             horizontal: 20, vertical: 0),
    //                                         border: const OutlineInputBorder(
    //                                           borderRadius: BorderRadius.all(Radius.circular(8)),
    //                                           borderSide: BorderSide.none,
    //                                         ),
    //                                         hintText: "Select Routes",
    //                                         hintStyle: TextStyle(
    //                                           color: grey5454,
    //                                           fontSize: 14,
    //                                           fontFamily: 'Poppins',
    //                                           fontWeight: wt500,
    //                                           height: 0,
    //                                         ),
    //                                         suffixIcon: value1.selected.isEmpty
    //                                             ? GestureDetector(
    //                                           onTap: () async {
    //                                             //  provider.getRoutes();
    //                                             // await provider.getAllProducts();
    //                                             fieldFocusNode.requestFocus();
    //                                           },
    //                                           child: const Icon(Icons.keyboard_arrow_down,
    //                                               color: grey5454),
    //                                         )
    //                                             : GestureDetector(
    //                                           onTap: () {
    //                                             value1.selectType('');
    //                                             fieldTextEditingController.clear();
    //                                           },
    //                                           child: const Icon(Icons.clear,
    //                                               size: 19, color: grey5454),
    //                                         ),
    //                                       ),
    //                                       style: TextStyle(fontWeight: wt400, fontSize: 14),
    //                                     );
    //                                   },
    //                                   onSelected: (String selection) {
    //                                     provider.selectType(selection);
    //                                     FocusScope.of(context).unfocus();
    //                                   },
    //                                   optionsViewBuilder: (BuildContext context,
    //                                       AutocompleteOnSelected<String> onSelected,
    //                                       Iterable<String> options) {
    //                                     return Align(
    //                                       alignment: Alignment.topLeft,
    //                                       child: Material(
    //                                         child: Container(
    //                                           decoration: BoxDecoration(
    //                                             borderRadius: BorderRadius.circular(14),
    //                                             color: Colors.white,
    //                                           ),
    //                                           width: width - 20,
    //                                           height: 200,
    //                                           child: ListView.builder(
    //                                             padding: const EdgeInsets.all(10.0),
    //                                             itemCount: options.length,
    //                                             itemBuilder: (BuildContext context, int index) {
    //                                               final String option = options.elementAt(index);
    //
    //                                               return GestureDetector(
    //                                                 onTap: () {
    //                                                   onSelected(option);
    //                                                 },
    //                                                 child: Container(
    //                                                   color: Colors.white,
    //                                                   height: 50,
    //                                                   width: width - 30,
    //                                                   child: Column(
    //                                                     crossAxisAlignment: CrossAxisAlignment.start,
    //                                                     children: [
    //                                                       Text(option,
    //                                                           style: TextStyle(
    //                                                               fontWeight: wt500, color: grey5454)),
    //                                                       const SizedBox(height: 10),
    //                                                     ],
    //                                                   ),
    //                                                 ),
    //                                               );
    //                                             },
    //                                           ),
    //                                         ),
    //                                       ),
    //                                     );
    //                                   },
    //                                 );
    //                               },
    //                             );
    //                           }
    //                         );
    //                       }
    //                     ),
    //                   ),
    //
    //                   // staff selection...........
    //                   sizedBoxHT15,
    //                   if (driver.selectedRoute  != '') ...[
    //                     // Row(
    //                     //   mainAxisAlignment: MainAxisAlignment.start,
    //                     //   children: [
    //                     //     Expanded(
    //                     //       child: GestureDetector(
    //                     //         onTap: () => value.selectStaffType('Driver'),
    //                     //         child: Container(
    //                     //           height: 35,
    //                     //           decoration: BoxDecoration(
    //                     //             color: value.staffType == 'Driver' ? Color(0xFF008ED0) : Colors.white,
    //                     //             borderRadius: BorderRadius.circular(12),
    //                     //             boxShadow: [
    //                     //               BoxShadow(
    //                     //                 color: Colors.black.withOpacity(0.12),
    //                     //                 blurRadius: 5,
    //                     //                 offset: Offset(0, 2),
    //                     //               ),
    //                     //             ],
    //                     //           ),
    //                     //           child: Center(
    //                     //             child: Text(
    //                     //               'SalesExecutive',
    //                     //               style: TextStyle(
    //                     //                 color: value.staffType == 'Driver' ? Colors.white : Color(0xFF111111),
    //                     //                 fontWeight: FontWeight.w600,
    //                     //               ),
    //                     //             ),
    //                     //           ),
    //                     //         ),
    //                     //       ),
    //                     //     ),
    //                     //     sizedBoxWT10,
    //                     //     Expanded(
    //                     //       child: GestureDetector(
    //                     //         onTap: () => value.selectStaffType('Driver'),
    //                     //         child: Container(
    //                     //           height: 35,
    //                     //           decoration: BoxDecoration(
    //                     //             color: value.staffType == 'Driver' ? Color(0xFF008ED0) : Colors.white,
    //                     //             borderRadius: BorderRadius.circular(12),
    //                     //             boxShadow: [
    //                     //               BoxShadow(
    //                     //                 color: Colors.black.withOpacity(0.12),
    //                     //                 blurRadius: 5,
    //                     //                 offset: Offset(0, 2),
    //                     //               ),
    //                     //             ],
    //                     //           ),
    //                     //           child: Center(
    //                     //             child: Text(
    //                     //               'Driver',
    //                     //               style: TextStyle(
    //                     //                 color: value.staffType == 'Driver' ? Colors.white : Color(0xFF111111),
    //                     //                 fontWeight: FontWeight.w600,
    //                     //               ),
    //                     //             ),
    //                     //           ),
    //                     //         ),
    //                     //       ),
    //                     //     ),
    //                     //   ],
    //                     // ),
    //
    //                     sizedBoxHT20,
    //                     if (driver.selectedRoute  != '') ...[
    //                       // SpecialOrderRequestForStoreOperator(
    //                       //   backgroundColor: whiteFFFF,
    //                       //   itemBackgroundColor: whiteF7F7,
    //                       // ),
    //                       Row(
    //                         children: [
    //                           InkWell(
    //                             child: Icon(
    //                               CupertinoIcons.arrow_up_circle_fill,
    //                               color: Colors.green,
    //                             ),
    //                             onTap: () {
    //                               // value. getAllProducts();
    //                             },
    //                           ),
    //                           sizedBoxWT10,
    //                           Text_Widget(
    //                             text: 'Loading',
    //                             fontSize: font22,
    //                             fontweight: wt500,
    //                             color: black1111,
    //                           ),
    //                         ],
    //                       ),
    //                       sizedBoxHT15,
    //                       BottleInputWidget(
    //                         controller: driver.loadingFiveGallonBottleController,
    //                         backgroundColor: greenFFBA,
    //                         bottleImagePath: 'assets/bottleFilled_Img.png',
    //                         quantityBoxColor: greenFFD9,
    //                         bottleText: driver.fiveGallonList.isNotEmpty
    //                             ? driver.fiveGallonList.first.productName
    //                             : 'loading.....',
    //                         packageImagePath: 'assets/icons/package-received.png',
    //                       ),
    //
    //                       sizedBoxHT10,
    //                       BottleInputWidget(
    //                         controller: driver.loadedEmptyFiveGallonBottleController,
    //                         backgroundColor: greenFFBA,
    //                         bottleImagePath: 'assets/bottleEmpty_Img.png',
    //                         quantityBoxColor: greenFFD9,
    //                         bottleText: 'Empty Five Gallon Bottle',
    //                         packageImagePath: 'assets/icons/package-received.png',
    //                       ),
    //                       sizedBoxHT20,
    //                       InkWell(
    //                         onTap: value.toggleDropdown,
    //                         child: Container(
    //                           padding: EdgeInsets.only(bottom: 10),
    //                           child: Row(
    //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                             children: [
    //                               Text_Widget(
    //                                 text: "Other Products",
    //                                 fontSize: font20,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                               InkWell(
    //                                 onTap: value.toggleDropdown,
    //                                 child: CircleAvatar(
    //                                   backgroundColor: whiteFFFF,
    //                                   radius: 15,
    //                                   child: Center(
    //                                     child: Icon(
    //                                       value.isDropdownVisible
    //                                           ? Icons.keyboard_arrow_up
    //                                           : Icons.keyboard_arrow_down,
    //                                       color: black1111,
    //                                       weight: 2,
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ),
    //                             ],
    //                           ),
    //                         ),
    //                       ),
    //                       if (value.isDropdownVisible)
    //                         Column(
    //                           children: [
    //                             Align(
    //                               alignment: Alignment.centerLeft,
    //                               child: Text_Widget(
    //                                 text: "Pet Bottles",
    //                                 fontSize: font16,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                             ),
    //                             sizedBoxHT10,
    //                             ListView.builder(
    //                               shrinkWrap: true,
    //                               physics: const NeverScrollableScrollPhysics(),
    //                               itemCount: petBottlesLoadingList.length,
    //                               itemBuilder: (context, index) {
    //                                 List<LoadedClass> petBottlesLoadingList = driver.loadingList
    //                                     .where((item) => item.productCategory == "Pet Bottles")
    //                                     .toList();
    //                                 final item = petBottlesLoadingList[index];
    //
    //                                 return Padding(
    //                                   padding: const EdgeInsets.only(bottom: 10),
    //                                   child: ProductsWidget(
    //                                     controller: item.controller,
    //                                     iconData: Icons.arrow_upward_outlined,
    //                                     productColor: greenFFBA,
    //                                     backgroundColor: Colors.white,
    //                                     quantityBoxColor: whiteF7F7,
    //                                     bottleText: item.productName,
    //                                     packageImagePath:
    //                                     'assets/icons/package-received.png',
    //                                   ),
    //                                 );
    //                               },
    //                             ),
    //                             Align(
    //                               alignment: Alignment.centerLeft,
    //                               child: Text_Widget(
    //                                 text: "Accessories",
    //                                 fontSize: font16,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                             ),
    //                             sizedBoxHT10,
    //                             ListView.builder(
    //                               shrinkWrap: true,
    //                               physics: const NeverScrollableScrollPhysics(),
    //                               itemCount: accessoriesLoadingList.length,
    //                               itemBuilder: (context, index) {
    //                                 final item = accessoriesLoadingList[index];
    //
    //                                 return Padding(
    //                                   padding: const EdgeInsets.only(bottom: 10),
    //                                   child: ProductsWidget(
    //                                     controller: item.controller,
    //                                     iconData: Icons.arrow_upward_outlined,
    //                                     productColor: greenFFBA,
    //                                     backgroundColor: Colors.white,
    //                                     quantityBoxColor: whiteF7F7,
    //                                     bottleText: item.productName,
    //                                     packageImagePath:
    //                                     'assets/icons/package-received.png',
    //                                   ),
    //                                 );
    //                               },
    //                             ),
    //                           ],
    //                         ),
    //                       SizedBox(
    //                         height: 25,
    //                       ),
    //                       Divider(),
    //                       SizedBox(
    //                         height: 25,
    //                       ),
    //                       Row(
    //                         children: [
    //                           Icon(
    //                             CupertinoIcons.arrow_down_circle_fill,
    //                           ),
    //                           sizedBoxWT10,
    //                           Text_Widget(
    //                             text: 'Unloading',
    //                             fontSize: font22,
    //                             fontweight: wt500,
    //                             color: black1111,
    //                           ),
    //                         ],
    //                       ),
    //                       sizedBoxHT15,
    //                       BottleInputWidget(
    //                         controller: value.unloadedFiveGallonBottleController,
    //                         backgroundColor: greenFFBA,
    //                         bottleImagePath: 'assets/bottleFilled_Img.png',
    //                         quantityBoxColor: greenFFD9,
    //                         bottleText: value.fiveGallonList.isNotEmpty
    //                             ? value.fiveGallonList.first.productName
    //                             : 'loading.....',
    //                         packageImagePath: 'assets/icons/package-received.png',
    //                       ),
    //                       sizedBoxHT10,
    //                       BottleInputWidget(
    //                         controller: value.unloadedEmptyFiveGallonBottleController,
    //                         backgroundColor: redD0CA,
    //                         bottleImagePath: 'assets/bottleEmpty_Img.png',
    //                         quantityBoxColor: redDFDB,
    //                         bottleText: 'Empty Five Gallon Bottle',
    //                         packageImagePath: 'assets/icons/package-received.png',
    //                       ),
    //                       sizedBoxHT10,
    //                       InkWell(
    //                         onTap: value.toggleDropdown2,
    //                         child: Container(
    //                           padding: EdgeInsets.only(bottom: 10),
    //                           child: Row(
    //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                             children: [
    //                               Text_Widget(
    //                                 text: "Other Products",
    //                                 fontSize: font20,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                               InkWell(
    //                                 onTap: value.toggleDropdown2,
    //                                 child: CircleAvatar(
    //                                   backgroundColor: whiteFFFF,
    //                                   radius: 15,
    //                                   child: Center(
    //                                     child: Icon(
    //                                       value.isDropdownVisible2
    //                                           ? Icons.keyboard_arrow_up
    //                                           : Icons.keyboard_arrow_down,
    //                                       color: black1111,
    //                                       weight: 2,
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ),
    //                             ],
    //                           ),
    //                         ),
    //                       ),
    //                       if (value.isDropdownVisible2)
    //                         Column(
    //                           children: [
    //                             Align(
    //                               alignment: Alignment.centerLeft,
    //                               child: Text_Widget(
    //                                 text: "Pet Bottles",
    //                                 fontSize: font16,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                             ),
    //                             sizedBoxHT10,
    //                             ListView.builder(
    //                               shrinkWrap: true,
    //                               physics: const NeverScrollableScrollPhysics(),
    //                               itemCount: petBottlesUnloadedList.length,
    //                               itemBuilder: (context, index) {
    //                                 final item = petBottlesUnloadedList[index];
    //                                 return Padding(
    //                                   padding: const EdgeInsets.only(bottom: 10),
    //                                   child: ProductsWidget(
    //                                     controller: item.controller,
    //                                     iconData: Icons.arrow_downward_sharp,
    //                                     productColor: redD0CA,
    //                                     backgroundColor: Colors.white,
    //                                     quantityBoxColor: whiteF7F7,
    //                                     bottleText: item.productName,
    //                                     packageImagePath:
    //                                     'assets/icons/package-received.png',
    //                                   ),
    //                                 );
    //                               },
    //                             ),
    //                             Align(
    //                               alignment: Alignment.centerLeft,
    //                               child: Text_Widget(
    //                                 text: "Accessories",
    //                                 fontSize: font16,
    //                                 fontweight: wt400,
    //                                 color: black1111,
    //                               ),
    //                             ),
    //                             sizedBoxHT10,
    //                             ListView.builder(
    //                               shrinkWrap: true,
    //                               physics: const NeverScrollableScrollPhysics(),
    //                               itemCount: accessoriesUnloadedList.length,
    //                               itemBuilder: (context, index) {
    //                                 final item = accessoriesUnloadedList[index];
    //                                 return Padding(
    //                                   padding: const EdgeInsets.only(bottom: 10),
    //                                   child: ProductsWidget(
    //                                     controller: item.controller,
    //                                     iconData: Icons.arrow_downward_sharp,
    //                                     productColor: redD0CA,
    //                                     backgroundColor: Colors.white,
    //                                     quantityBoxColor: whiteF7F7,
    //                                     bottleText:item.productName,
    //                                     packageImagePath:
    //                                     'assets/icons/package-received.png',
    //                                   ),
    //                                 );
    //                               },
    //                             ),
    //                           ],
    //                         ),
    //                       sizedBoxHT40
    //                     ],
    //                   ]]),
    //               ),
    //             );
    //           }
    //         ),
    //         bottomNavigationBar:
    //         Padding(
    //           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    //           child: PrimaryButton_Widget(
    //             text: 'Continue',
    //             onPressed: () {
    //               final provider = Provider.of<DriverProvider>(context, listen: false);
    //
    //               // Process loaded pet bottles
    //               List<Map<String, dynamic>> loadedPetBottleData = value.loadingList
    //                   .where((item) => item.productCategory == "Pet Bottles" &&
    //                   (int.tryParse(item.controller.text) ?? 0) > 0)
    //                   .map((item) => {
    //                 'productName': item.productName,
    //                 'quantity': int.tryParse(item.controller.text) ?? 0,
    //                 'productCategory': 'Pet Bottles',
    //               })
    //                   .toList();
    //
    //               // Process loaded accessories - only if they have quantity > 0
    //               List<Map<String, dynamic>> loadedAccessoriesData = value.loadingList
    //                   .where((item) => item.productCategory == "Accessories" &&
    //                   (int.tryParse(item.controller.text) ?? 0) > 0)
    //                   .map((item) => {
    //                 'productName': item.productName,
    //                 'quantity': int.tryParse(item.controller.text) ?? 0,
    //                 'productCategory': 'Accessories',
    //               })
    //                   .toList();
    //
    //               // Process unloaded pet bottles - only if they have quantity > 0
    //               List<Map<String, dynamic>> unloadedPetBottleData = value.unloadedList
    //                   .where((item) => item.productCategory == "Pet Bottles" &&
    //                   (int.tryParse(item.controller.text) ?? 0) > 0)
    //                   .map((item) => {
    //                 'productName': item.productName,
    //                 'quantity': int.tryParse(item.controller.text) ?? 0,
    //                 'productCategory': 'Pet Bottles',
    //               })
    //                   .toList();
    //
    //               // Process unloaded accessories - only if they have quantity > 0
    //               List<Map<String, dynamic>> unloadedAccessoriesData = value.unloadedList
    //                   .where((item) => item.productCategory == "Accessories" &&
    //                   (int.tryParse(item.controller.text) ?? 0) > 0)
    //                   .map((item) => {
    //                 'productName': item.productName,
    //                 'quantity': int.tryParse(item.controller.text) ?? 0,
    //                 'productCategory': 'Accessories',
    //               })
    //                   .toList();
    //
    //               // Create or update the otherProducts map
    //               Map<String, dynamic> otherProducts =
    //               provider.stockTransferData?.otherProducts != null
    //                   ? Map<String, dynamic>.from(provider.stockTransferData!.otherProducts as Map<String, dynamic>)
    //                   : {};
    //
    //               // Update the LOADED list in otherProducts
    //               otherProducts['LOADED'] = [
    //                 ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
    //                     .where((product) =>
    //                 product is Map &&
    //                     product['productCategory']?.toString() != 'Pet Bottles' &&
    //                     product['productCategory']?.toString() != 'Accessories')
    //                     .toList(),
    //                 ...loadedPetBottleData,
    //                 ...loadedAccessoriesData,
    //               ];
    //
    //               // Update the UNLOADED list in otherProducts
    //               otherProducts['UNLOADED'] = [
    //                 ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
    //                     .where((product) =>
    //                 product is Map &&
    //                     product['productCategory']?.toString() != 'Pet Bottles' &&
    //                     product['productCategory']?.toString() != 'Accessories')
    //                     .toList(),
    //                 ...unloadedPetBottleData,
    //                 ...unloadedAccessoriesData,
    //               ];
    //
    //               // Update the stock transfer data
    //               provider.updateStockTransferData(StockTransferClass(
    //                 fiveGallonBottle: int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0,
    //                 emptyFiveGallonBottle: int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0,
    //                 unloadedFiveGallonBottle: int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0,
    //                 unloadedEmptyFiveGallonBottle: int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0,
    //                 otherProducts: otherProducts,
    //               ));
    //               provider.calculateAndUpdateRemainingStock();
    //               callNext(TransferpreviewScreen(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,), context);
    //
    //             },
    //             height: height / 18,
    //             width: 365,
    //           ),
    //         ),
    //
    //       );
    //     }
    // );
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