import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../Driver/views/stockTransferScreen/TransferPreviewDriver.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../Store Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import '../navBar/bottomNavigation_Widget.dart';
import 'TransferPreviewScreenForSalesExecutive.dart';


class TransferForSalesExecutives extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  TransferForSalesExecutives(
      {super.key,
        required this.addedById,
        required this.addedByName,
        required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Consumer<SalesExecutiveProvider>(
        builder: (context1, value, child) {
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
                callNextReplacement(BottomNavigation(userName: addedByName,userId: addedById,userPhone: addedByPhone,regionId: '',region: '',), context);
              },
              height: height / 12.7,
            ),
            backgroundColor: whiteF7F7,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(children: [
                  sizedBoxHT5,



                  //Route DropDown
                  sizedBoxHT8,
               RouteSelectionWidget(width: width),

                  // staff selection...........

                  sizedBoxHT20,

                    // SpecialOrderRequestForStoreOperator(
                    //   backgroundColor: whiteFFFF,
                    //   itemBackgroundColor: whiteF7F7,
                    // ),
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
                    sizedBoxHT40
                  ],
                ),
              ),
            ),

            bottomNavigationBar: value.selectedRoute != ''
                ? Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {
                  final provider = Provider.of<SalesExecutiveProvider>(
                      context,
                      listen: false);



                  if (value.selectedRoute.isEmpty
                     ) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please select assigned values"),
                        duration: Duration(seconds: 3),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  if (value.selectedRoute.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please select a route"),
                        duration: Duration(seconds: 3),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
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

          );
        });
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
  String? _currentUserRoute;

  @override
  void initState() {
    super.initState();
    _loadCurrentUserRoute();
  }

  Future<void> _loadCurrentUserRoute() async {
    final prefs = await SharedPreferences.getInstance();
    final route = prefs.getString('route');

    setState(() {
      _currentUserRoute = route;
    });
  }

  Iterable<String> _convertToStringList(List<dynamic> dynamicList) {
    return dynamicList.map((item) => item.toString()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<SalesExecutiveProvider>(
        builder: (context, provider, child) {
          return provider.salesExecutiveRouteList.isNotEmpty
              ? Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.salesExecutiveRouteList.isEmpty) {
                return const <String>['No assigned routes'];
              }

              final stringRoutes = _convertToStringList(provider.salesExecutiveRouteList);

              // Filter out the current user's route from the dropdown list
              return stringRoutes
                  .where((String route) =>
              route.toLowerCase().contains(textEditingValue.text.toLowerCase()) &&
                  route != _currentUserRoute) // This removes the current user's route
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              // Get the parent Consumer's value
              final parentValue = Provider.of<SalesExecutiveProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  // Always request focus regardless of whether text is empty or not
                  fieldFocusNode.requestFocus();

                  // Force show options by simulating an empty query then restoring text
                  if (fieldTextEditingController.text.isNotEmpty) {
                    final currentText = fieldTextEditingController.text;
                    fieldTextEditingController.clear();
                    // Use a slight delay to ensure the options appear
                    Future.delayed(Duration(milliseconds: 50), () {
                      fieldTextEditingController.text = currentText;
                      // Select all text for easy replacement
                      fieldTextEditingController.selection = TextSelection(
                        baseOffset: 0,
                        extentOffset: currentText.length,
                      );
                    });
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
                  suffixIcon: GestureDetector(
                    onTap: () {
                      if (fieldTextEditingController.text.isNotEmpty) {
                        // Clear text if there is text
                        fieldTextEditingController.clear();
                      } else {
                        // Show dropdown if already empty
                        fieldFocusNode.requestFocus();
                      }
                    },
                    child: Icon(
                      fieldTextEditingController.text.isEmpty ? Icons.keyboard_arrow_down : Icons.clear,
                      size: fieldTextEditingController.text.isEmpty ? 24 : 19,
                      color: grey5454,
                    ),
                  ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              // When a route is selected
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
          )
              : Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: whiteFFFF,
            ),
            child: Text(
              "No routes available",
              style: TextStyle(
                color: grey5454,
                fontSize: 14,
                fontWeight: wt500,
              ),
            ),
          );
        },
      ),
    );
  }
}