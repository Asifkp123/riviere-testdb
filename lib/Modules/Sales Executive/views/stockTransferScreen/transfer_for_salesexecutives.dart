import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../../Driver/Provider/Driver_provider.dart';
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
              .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
              .toList();

          List<UnloadedClass> petBottlesUnloadedList = value.unloadedList
              .where((item) => item.productCategory == "Pet Bottles")
              .toList();

          List<UnloadedClass> accessoriesUnloadedList = value.unloadedList
              .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
              .toList();

          return Scaffold(
            appBar: Appbar_Widget(
              title: 'Stock Transfer',
              onBackPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                String? regionId = prefs.getString('regionId');
                String? region = prefs.getString('region');
                callNextReplacement(BottomNavigation(userName: addedByName,userId: addedById,userPhone: addedByPhone,regionId: regionId??'',region: region??'',), context);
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
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => value.selectStaffType('Route'),
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: value.staffType == 'Route'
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
                                    color: value.staffType == 'Route'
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
                            onTap: () => value.selectStaffType('Sales Executive'),
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: value.staffType == 'Sales Executive'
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
                                    color: value.staffType == 'Sales Executive'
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
                    ),
                     sizedBoxHT10,
                    value.staffType == 'Route'?
                    RouteSelectionWidget(width: width,):
                    SalesExecutiveDropdown(),
                    // staff selection...........
                    sizedBoxHT20,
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
                        packageImagePath:
                        'assets/icons/package-received.png',
                        bottleType: "FILLED",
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
                      padding: EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(23),
                      ),
                        child: InkWell(
                          onTap: value.toggleDropdown,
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
                                    productId: item.productId,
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
                      sizedBoxHT40
                    ],
                  ),
                ),
              ),
            ),

            bottomNavigationBar: (value.selectedRoute != '' || value.selectedExecutiveForSt.isNotEmpty)
                ? value.isValidating
                ? SafeArea(child: Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5)))
                : SafeArea(
                  child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                child: PrimaryButton_Widget(
                  text: 'Continue',
                  onPressed: () async{
                    bool isStockValid = await value.validateAllStocksBeforeContinue(context);
                    if (!isStockValid) {
                      return;
                    }
                    final staffTypeSelected = value.staffType.isNotEmpty && (value.staffType == 'Route' || value.staffType == 'Sales Executive');
                    if (!staffTypeSelected) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please select Route or Sales Executive"),
                          duration: Duration(seconds: 3),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                  
                  
                    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                    if ((provider.routeController == null || provider.routeController!.text.isEmpty) &&
                        provider.selectedExecutiveForSt.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please select a route and a sales executive"),
                          duration: Duration(seconds: 3),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                  
                    if (value.staffType == 'Route') {
                      if (provider.routeController == null || provider.routeController!.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Please select dropdown values"),
                            duration: Duration(seconds: 3),
                            backgroundColor: whiteF7F7,
                          ),
                        );
                        return;
                      }
                      value.selectedRoute = provider.routeController!.text;
                    }
                  
                    // Sales Executive selection validation
                    if (value.staffType == 'Sales Executive') {
                      if (provider.selectedExecutiveForSt.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Please select dropdown values"),
                            duration: Duration(seconds: 3),
                            backgroundColor: whiteF7F7,
                          ),
                        );
                        return;
                      }
                    }


                    // -------------------------------------------------------------
                    // 🛑 FIRST CHECK: PENDING STOCK TRANSFER CHECK
                    // -------------------------------------------------------------
                    bool hasPending = await provider.checkTodayPendingStockTransferExists();
                    if (hasPending) {

                      String targetName = provider.pendingTransferTargetName.isNotEmpty
                          ? provider.pendingTransferTargetName
                          : (value.staffType == 'Sales Executive'
                          ? (provider.selectedExecutiveForSt.isNotEmpty
                          ? provider.selectedExecutiveForSt
                          : 'Sales Executive')
                          : (value.selectedRoute.isNotEmpty
                          ? "Route ${value.selectedRoute}"
                          : "Route"));

                      String effectiveStaffType = provider.pendingTransferTargetName.toLowerCase().contains('route')
                          ? 'Route'
                          : (provider.pendingTransferTargetName.toLowerCase().contains('account')
                          ? 'Sales Executive'
                          : value.staffType);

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
                  
                      List<Map<String, dynamic>> loadedAccessoriesData = value.loadingList.where((item) =>
                      (item.productCategory == "Accessories" || item.productCategory == "Others") &&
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
                      (item.productCategory == "Accessories" || item.productCategory == "Others") &&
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

              return stringRoutes
                  .where((String route) =>
                  route.toLowerCase().contains(textEditingValue.text.toLowerCase()))
                  .toList();

            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              final parentValue = Provider.of<SalesExecutiveProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  fieldFocusNode.requestFocus();
                  if (fieldTextEditingController.text.isNotEmpty) {
                    final currentText = fieldTextEditingController.text;
                    fieldTextEditingController.clear();
                    Future.delayed(Duration(milliseconds: 50), () {
                      fieldTextEditingController.text = currentText;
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
                        fieldTextEditingController.clear();
                      } else {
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
              // Find the index of selected route and update provider
              final selectedIndex = provider.salesExecutiveRouteList.indexOf(selection);
              if (selectedIndex != -1) {
                provider.selectRoute(selectedIndex);
              }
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
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);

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
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);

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
                      onSubmitted: onSubmitted,
                      onTap: () {
                        print('Manual tap on field index: $fieldIndex');


                      },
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

class SalesExecutiveDropdown extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  SalesExecutiveDropdown({Key? key}) : super(key: key);

  Future<String> getLoggedInUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('userName') ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, child) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) async {
              if (provider.executiveNames.isEmpty && !provider.isLoadingExecutives) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  // provider.fetchSalesExecutives();
                });
              }

              if (provider.isLoadingExecutives) {
                return <String>[];
              }
              if (provider.executiveNames.isEmpty) {
                return ['No executives found'];
              }

              String loggedInUserName = await getLoggedInUserName();
              return provider.executiveNames
                  .where((String name) =>
              name.toLowerCase().contains(textEditingValue.text.toLowerCase()) &&
                  name != loggedInUserName)
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              if (provider.selectedExecutiveForSt.isNotEmpty &&
                  fieldTextEditingController.text.isEmpty) {
                fieldTextEditingController.text = provider.selectedExecutiveForSt;
              }

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  if (!provider.isLoadingExecutives) {
                    if (provider.executiveNames.isEmpty) {
                      provider.fetchSalesExecutives();
                    }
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
                  hintStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedExecutiveForSt.isEmpty
                      ? GestureDetector(
                    onTap: () async {
                      if (!provider.isLoadingExecutives) {
                        if (provider.executiveNames.isEmpty) {
                          await provider.fetchSalesExecutives();
                        }
                        fieldFocusNode.requestFocus();
                      }
                    },
                    child: provider.isLoadingExecutives
                        ? Container(
                      width: 20,
                      height: 20,
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
                      ),
                    )
                        : const Icon(Icons.keyboard_arrow_down,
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
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              if (selection != 'Loading executives...' && selection != 'No executives found') {
                provider.selectExecutive(selection);
                FocusScope.of(context).unfocus();
              }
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
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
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
                                Text(
                                  option,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: option == 'Loading executives...' || option == 'No executives found'
                                        ? Colors.grey
                                        : Colors.black.withOpacity(0.67),
                                  ),
                                ),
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