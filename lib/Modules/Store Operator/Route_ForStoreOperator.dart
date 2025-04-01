import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/specialOrderSection.dart';


import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/storeManagerProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import 'StockTransferDetalPage.dart';
import 'modals/class.dart';

class DetailsPageStockTransfer extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   DetailsPageStockTransfer({super.key, this.executivename,required this.addedById,required this.addedByName,required this.addedByPhone});
  final String? executivename;
  // bool _isDropdownVisible = false;
  @override
  Widget build(BuildContext context) {
// In DetailsPageStockTransfer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      provider.selectStaffType("Sales Executive");
      provider.selectExecutive(executivename ?? "");
    });
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: executivename??'No Details',
            onBackPressed: () {
              Navigator.pop(context);
            },
            // onBackPressed: () {
            //   Navigator.pushReplacement(context,
            //       MaterialPageRoute(builder: (_) => RouteScreen_StoreOperator()));
            // },
            height: height / 12.7,
          ),
          body: Consumer<DbProviderForStoreOperator>(
            builder: (context1,value,child) {
              List<LoadedClass> petBottlesLoadingList = value.loadingList
                  .where((item) => item.productCategory == "Pet Bottles")
                  .toList();

              List<LoadedClass> accessoriesLoadingList = value.loadingList
                  .where((item) => item.productCategory == "Accessories")
                  .toList();

              List<UnloadedClass> petBottlesUnloadedList = value.unloadedList
                  .where((item) => item.productCategory == "Pet Bottles")
                  .toList();

              List<UnloadedClass>  accessoriesUnloadedList = value.unloadedList
                  .where((item) => item.productCategory == "Accessories")
                  .toList();
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Column(
                    children: [
                      // Row(
                      //   children: [
                      //     Container(
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 10, vertical: 10),
                      //       margin: const EdgeInsets.symmetric(vertical: 8),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(8),
                      //         color: whiteFFFF,
                      //       ),
                      //       child: Text_Widget(
                      //         text: 'Route -105',
                      //         fontSize: font16,
                      //         fontweight: wt600,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      SpecialOrderRequestForStoreOperator(
                        backgroundColor: whiteFFFF,
                        itemBackgroundColor: whiteF7F7,
                      ),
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
                              List<LoadedClass> petBottlesLoadingList = value.loadingList
                                  .where((item) => item.productCategory == "Pet Bottles")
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
                        // productId:value.fiveGallonList.first.productId  ,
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
                                  bottleText:item.productName,
                                  packageImagePath:
                                  'assets/icons/package-received.png',
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      sizedBoxHT40
                    ],
                  ),
                ),
              );
            }
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: PrimaryButton_Widget(
              text: 'Continue',
              onPressed: () {
                final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

                // Check if at least one item has a count
                bool hasAtLeastOneCount = false;

                // Check loading five gallon bottles
                if ((int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0) > 0) {
                  hasAtLeastOneCount = true;
                }

                // Check loaded empty five gallon bottles
                if ((int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                  hasAtLeastOneCount = true;
                }

                // Check unloaded five gallon bottles
                if ((int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0) > 0) {
                  hasAtLeastOneCount = true;
                }

                // Check unloaded empty five gallon bottles
                if ((int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                  hasAtLeastOneCount = true;
                }

                // Check loaded pet bottles and accessories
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
                  List<Map<String, dynamic>> loadedPetBottleData = value.loadingList
                      .where((item) => item.productCategory == "Pet Bottles" &&
                      (int.tryParse(item.controller.text) ?? 0) > 0)
                      .map((item) => {
                    'productName': item.productName,
                    'quantity': int.tryParse(item.controller.text) ?? 0,
                    'productCategory': 'Pet Bottles',
                  })
                      .toList();

                  // Process loaded accessories - only if they have quantity > 0
                  List<Map<String, dynamic>> loadedAccessoriesData = value.loadingList
                      .where((item) => item.productCategory == "Accessories" &&
                      (int.tryParse(item.controller.text) ?? 0) > 0)
                      .map((item) => {
                    'productName': item.productName,
                    'quantity': int.tryParse(item.controller.text) ?? 0,
                    'productCategory': 'Accessories',
                  })
                      .toList();

                  // Process unloaded pet bottles - only if they have quantity > 0
                  List<Map<String, dynamic>> unloadedPetBottleData = value.unloadedList
                      .where((item) => item.productCategory == "Pet Bottles" &&
                      (int.tryParse(item.controller.text) ?? 0) > 0)
                      .map((item) => {
                    'productName': item.productName,
                    'quantity': int.tryParse(item.controller.text) ?? 0,
                    'productCategory': 'Pet Bottles',
                  })
                      .toList();

                  // Process unloaded accessories - only if they have quantity > 0
                  List<Map<String, dynamic>> unloadedAccessoriesData = value.unloadedList
                      .where((item) => item.productCategory == "Accessories" &&
                      (int.tryParse(item.controller.text) ?? 0) > 0)
                      .map((item) => {
                    'productName': item.productName,
                    'quantity': int.tryParse(item.controller.text) ?? 0,
                    'productCategory': 'Accessories',
                  })
                      .toList();

                  // Create or update the otherProducts map
                  Map<String, dynamic> otherProducts =
                  provider.stockTransferData?.otherProducts != null
                      ? Map<String, dynamic>.from(provider.stockTransferData!.otherProducts as Map<String, dynamic>)
                      : {};

                  // Update the LOADED list in otherProducts
                  otherProducts['LOADED'] = [
                    ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
                        .where((product) =>
                    product is Map &&
                        product['productCategory']?.toString() != 'Pet Bottles' &&
                        product['productCategory']?.toString() != 'Accessories')
                        .toList(),
                    ...loadedPetBottleData,
                    ...loadedAccessoriesData,
                  ];

                  // Update the UNLOADED list in otherProducts
                  otherProducts['UNLOADED'] = [
                    ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
                        .where((product) =>
                    product is Map &&
                        product['productCategory']?.toString() != 'Pet Bottles' &&
                        product['productCategory']?.toString() != 'Accessories')
                        .toList(),
                    ...unloadedPetBottleData,
                    ...unloadedAccessoriesData,
                  ];

                  // Update the stock transfer data
                  provider.updateStockTransferData(StockTransferClass(
                    fiveGallonBottle: int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0,
                    emptyFiveGallonBottle: int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0,
                    unloadedFiveGallonBottle: int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0,
                    unloadedEmptyFiveGallonBottle: int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0,
                    otherProducts: otherProducts,
                  ));
                  provider.calculateAndUpdateRemainingStock();

                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => StockTransferDetailPage(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,)));
                } else {
                  // Show snackbar in Malayalam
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


        );
      }
    );
  }
}



class DetailsPageStockTransferForRoute extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  DetailsPageStockTransferForRoute({super.key, this.routeNumber,required this.addedById,required this.addedByName,required this.addedByPhone});
  final String? routeNumber;
  // bool _isDropdownVisible = false;
  @override
  Widget build(BuildContext context) {
// In DetailsPageStockTransferForRoute
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      provider.selectStaffType("Route");
      provider.setSelectedRoute(routeNumber ?? "");
    });
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
          if (routeNumber != null && routeNumber!.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              value.setCurrentRouteNumber(routeNumber!);
            });
          }

          return Scaffold(
              backgroundColor: whiteF7F7,
              appBar: Appbar_Widget(
                title: routeNumber??'No Details',
                onBackPressed: () {
                  Navigator.pop(context);
                },
                // onBackPressed: () {
                //   Navigator.pushReplacement(context,
                //       MaterialPageRoute(builder: (_) => RouteScreen_StoreOperator()));
                // },
                height: height / 12.7,
              ),
              body: Consumer<DbProviderForStoreOperator>(
                  builder: (context1,value,child) {
                    List<LoadedClass> petBottlesLoadingList = value.loadingList
                        .where((item) => item.productCategory == "Pet Bottles")
                        .toList();

                    List<LoadedClass> accessoriesLoadingList = value.loadingList
                        .where((item) => item.productCategory == "Accessories")
                        .toList();

                    List<UnloadedClass> petBottlesUnloadedList = value.unloadedList
                        .where((item) => item.productCategory == "Pet Bottles")
                        .toList();

                    List<UnloadedClass>  accessoriesUnloadedList = value.unloadedList
                        .where((item) => item.productCategory == "Accessories")
                        .toList();
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        child: Column(
                          children: [
                            // Row(
                            //   children: [
                            //     Container(
                            //       padding: const EdgeInsets.symmetric(
                            //           horizontal: 10, vertical: 10),
                            //       margin: const EdgeInsets.symmetric(vertical: 8),
                            //       decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(8),
                            //         color: whiteFFFF,
                            //       ),
                            //       child: Text_Widget(
                            //         text: 'Route -105',
                            //         fontSize: font16,
                            //         fontweight: wt600,
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            SpecialOrderRequestForStoreOperator(
                              backgroundColor: whiteFFFF,
                              itemBackgroundColor: whiteF7F7,
                            ),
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
                              productId:value.fiveGallonList.first.productId  ,
                            ),

                            sizedBoxHT10,
                            BottleInputWidget(
                              controller: value.loadedEmptyFiveGallonBottleController,
                              backgroundColor: greenFFBA,
                              bottleImagePath: 'assets/bottleEmpty_Img.png',
                              quantityBoxColor: greenFFD9,
                              bottleText: 'Empty Five Gallon Bottle',
                              packageImagePath: 'assets/icons/package-received.png',
                              productId: '',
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
                                      List<LoadedClass> petBottlesLoadingList = value.loadingList
                                          .where((item) => item.productCategory == "Pet Bottles")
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
                              productId:value.fiveGallonList.first.productId  ,
                            ),
                            sizedBoxHT10,
                            BottleInputWidget(
                              controller: value.unloadedEmptyFiveGallonBottleController,
                              backgroundColor: redD0CA,
                              bottleImagePath: 'assets/bottleEmpty_Img.png',
                              quantityBoxColor: redDFDB,
                              bottleText: 'Empty Five Gallon Bottle',
                              packageImagePath: 'assets/icons/package-received.png',
                              productId: '',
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
                                          bottleText:item.productName,
                                          packageImagePath:
                                          'assets/icons/package-received.png',
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            sizedBoxHT40
                          ],
                        ),
                      ),
                    );
                  }
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: PrimaryButton_Widget(
                  text: 'Continue',
                  onPressed: () {
                    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

                    // Check if at least one item has a count
                    bool hasAtLeastOneCount = false;

                    // Check loading five gallon bottles
                    if ((int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0) > 0) {
                      hasAtLeastOneCount = true;
                    }

                    // Check loaded empty five gallon bottles
                    if ((int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                      hasAtLeastOneCount = true;
                    }

                    // Check unloaded five gallon bottles
                    if ((int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0) > 0) {
                      hasAtLeastOneCount = true;
                    }

                    // Check unloaded empty five gallon bottles
                    if ((int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0) > 0) {
                      hasAtLeastOneCount = true;
                    }

                    // Check loaded pet bottles and accessories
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
                      List<Map<String, dynamic>> loadedPetBottleData = value.loadingList
                          .where((item) => item.productCategory == "Pet Bottles" &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Pet Bottles',
                      })
                          .toList();

                      // Process loaded accessories - only if they have quantity > 0
                      List<Map<String, dynamic>> loadedAccessoriesData = value.loadingList
                          .where((item) => item.productCategory == "Accessories" &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Accessories',
                      })
                          .toList();

                      // Process unloaded pet bottles - only if they have quantity > 0
                      List<Map<String, dynamic>> unloadedPetBottleData = value.unloadedList
                          .where((item) => item.productCategory == "Pet Bottles" &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Pet Bottles',
                      })
                          .toList();

                      // Process unloaded accessories - only if they have quantity > 0
                      List<Map<String, dynamic>> unloadedAccessoriesData = value.unloadedList
                          .where((item) => item.productCategory == "Accessories" &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Accessories',
                      })
                          .toList();

                      // Create or update the otherProducts map
                      Map<String, dynamic> otherProducts =
                      provider.stockTransferData?.otherProducts != null
                          ? Map<String, dynamic>.from(provider.stockTransferData!.otherProducts as Map<String, dynamic>)
                          : {};

                      // Update the LOADED list in otherProducts
                      otherProducts['LOADED'] = [
                        ...(otherProducts['LOADED'] as List<dynamic>? ?? [])
                            .where((product) =>
                        product is Map &&
                            product['productCategory']?.toString() != 'Pet Bottles' &&
                            product['productCategory']?.toString() != 'Accessories')
                            .toList(),
                        ...loadedPetBottleData,
                        ...loadedAccessoriesData,
                      ];

                      // Update the UNLOADED list in otherProducts
                      otherProducts['UNLOADED'] = [
                        ...(otherProducts['UNLOADED'] as List<dynamic>? ?? [])
                            .where((product) =>
                        product is Map &&
                            product['productCategory']?.toString() != 'Pet Bottles' &&
                            product['productCategory']?.toString() != 'Accessories')
                            .toList(),
                        ...unloadedPetBottleData,
                        ...unloadedAccessoriesData,
                      ];

                      // Update the stock transfer data
                      provider.updateStockTransferData(StockTransferClass(
                        fiveGallonBottle: int.tryParse(value.loadingFiveGallonBottleController.text) ?? 0,
                        emptyFiveGallonBottle: int.tryParse(value.loadedEmptyFiveGallonBottleController.text) ?? 0,
                        unloadedFiveGallonBottle: int.tryParse(value.unloadedFiveGallonBottleController.text) ?? 0,
                        unloadedEmptyFiveGallonBottle: int.tryParse(value.unloadedEmptyFiveGallonBottleController.text) ?? 0,
                        otherProducts: otherProducts,
                      ));
                      provider.calculateAndUpdateRemainingStock();

                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => StockTransferDetailPage(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,)));
                    } else {
                      // Show snackbar in Malayalam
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


          );
        }
    );
  }
}
