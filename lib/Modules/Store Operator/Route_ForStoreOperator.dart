import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/specialOrderSection.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';


import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/storeManagerProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'StockTransferDetalPage.dart';
import 'modals/class.dart';

class DetailsPageStockTransfer extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String? executivename;
  final String? executiveId;

  DetailsPageStockTransfer({
    super.key,
    this.executivename,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.executiveId,
  });

  @override
  State<DetailsPageStockTransfer> createState() => _DetailsPageStockTransferState();
}

class _DetailsPageStockTransferState extends State<DetailsPageStockTransfer> {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_isInitialized && mounted) {
        _initializeProvider();
        _isInitialized = true;
      }
    });
  }

  void _initializeProvider() {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

    provider.resetSelections();
    provider.selectStaffType("Sales Executive");

    if (widget.executivename != null && widget.executivename!.isNotEmpty) {
      provider.selectExecutive(widget.executivename!);
      print("Setting executive in DetailsPage: ${widget.executivename}");
    }
  }

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value, child) {
          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
              title: widget.executivename??'No Details',
              onBackPressed: () {
                Navigator.pop(context);
              },
              // onBackPressed: () {
              //   Navigator.pushReplacement(context,
              //       MaterialPageRoute(builder: (_) => RouteScreen_StoreOperator()));
              // },
              height: height / 12.7,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Column(children: [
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
                        bottleText: value.filledFiveGallonList.isNotEmpty
                            ? value.filledFiveGallonList.first.productName
                            : 'Loading...',
                        packageImagePath: 'assets/icons/package-received.png',
                        bottleType: "FILLED",
                        // productId:value.fiveGallonList.first.productId  ,
                      ),
              
              
                      sizedBoxHT10,
              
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
                            /// Pet Bottles List.............
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                            Consumer<DbProviderForStoreOperator>(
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
                            Consumer<DbProviderForStoreOperator>(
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
                            Consumer<DbProviderForStoreOperator>(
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
                            Consumer<DbProviderForStoreOperator>(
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
                            Consumer<DbProviderForStoreOperator>(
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
                                              value.toggleItemExpansion("cupholder",sectionType: "loaded");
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
                                                  value.isItemExpanded("cupholder",sectionType: "loaded")
                                                      ? Icons.keyboard_arrow_up
                                                      : Icons.keyboard_arrow_down,
                                                  key: ValueKey(value.isItemExpanded("Tissue",sectionType: "loaded")),
                                                  color: black1111,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (value.isItemExpanded("cupholder",sectionType: "loaded"))
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(),
                                            itemCount: value.loadingList
                                                .where((item) => item.subCategoryName  ==  "Cup holder")
                                                .length,
                                            itemBuilder: (context, index) {
                                              final petBottlesLoadingList = value.loadingList
                                                  .where((item) => item.subCategoryName  ==  "Cup holder")
                                                  .toList();
                                              final item = petBottlesLoadingList[index];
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
                            Consumer<DbProviderForStoreOperator>(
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
                                                .where((item) => item.subCategoryName == "Others")
                                                .length,
                                            itemBuilder: (context, index) {
                                              final petBottlesLoadingList = value.loadingList
                                                  .where((item) => item.subCategoryName == "Others")
                                                  .toList();
                                              final item = petBottlesLoadingList[index];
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
                            Consumer<DbProviderForStoreOperator>(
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
                            BottleInputWidget(
                              controller: value.loadedEmptyFiveGallonBottleController,
                              backgroundColor: greenFFBA,
                              bottleImagePath: 'assets/bottleEmpty_Img.png',
                              quantityBoxColor: greenFFD9,
                              bottleText: value.emptyFiveGallonList.isNotEmpty
                                  ? value.emptyFiveGallonList.first.productName
                                  : 'Loading...',
                              packageImagePath: 'assets/icons/package-received.png',
                              // bottleType: "EMPTY",
                              // productId: '',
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
                          Spacer(),
                          Expanded(
                            child: Consumer<DbProviderForStoreOperator>(
                              builder: (context, provider, child) {
                                return GestureDetector(
                                  onTap: provider.isLoadingStock
                                      ? null
                                      : () => provider.onCurrentStockButtonPressed(context),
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
                      sizedBoxHT15,
                      BottleInputWidget(
                        controller: value.unloadedFiveGallonBottleController,
                        backgroundColor: redD0CA,
                        bottleImagePath: 'assets/bottleFilled_Img.png',
                        quantityBoxColor: redDFDB,
                        bottleText: value.filledFiveGallonList.isNotEmpty
                            ? value.filledFiveGallonList.first.productName
                            : 'loading.....',
                        packageImagePath: 'assets/icons/package-received.png',
                        // readOnly: true,
                        // bottleType: "FILLED",
                        // productId: value.fiveGallonList.first.productId,
                      ),
                      sizedBoxHT10,
                      BottleInputWidget(
                        controller: value.unloadedEmptyFiveGallonBottleController,
                        backgroundColor: redD0CA,
                        bottleImagePath: 'assets/bottleEmpty_Img.png',
                        quantityBoxColor: redDFDB,
                        bottleText: value.emptyFiveGallonList.isNotEmpty
                            ? value.emptyFiveGallonList.first.productName
                            : 'Loading...',
                        packageImagePath: 'assets/icons/package-received.png',
                        // readOnly: true,

                        // bottleType: "EMPTY",
                        // productId: '',
                      ),
                      sizedBoxHT10,
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(23),
                      ),
                        child: InkWell(
                          onTap: value.toggleDropdown2,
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
                      ),
                      if (value.isDropdownVisible2)
                        Column(
                          children: [
              
                            ///filled damage bottle .........
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                                          child: SizedBox(
                                            height: 250,
                                            child: ListView.builder(
                                              itemCount: value.unloadedList
                                                  .where((item) => item.productCategory == "Five Gallon Filled Damage Bottle")
                                                  .length,
                                              itemBuilder: (context, index) {
                                                final damageList = value.unloadedList
                                                    .where((item) => item.productCategory == "Five Gallon Filled Damage Bottle")
                                                    .toList();
                                                final item = damageList[index];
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
                                                    readOnly: true,
                                                    // productId: item.productId,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            sizedBoxHT10,
              
                            ///empty damage bottle .........
                            Consumer<DbProviderForStoreOperator>(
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
                                            "5 Gallon Empty Damage Bottle",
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
                                          child: SizedBox(
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              physics: NeverScrollableScrollPhysics(),
                                              itemCount: value.unloadedList
                                                  .where((item) => item.productCategory == "Empty Gallon Damage Bottle")
                                                  .length,
                                              itemBuilder: (context, index) {
                                                final damageList = value.unloadedList
                                                    .where((item) => item.productCategory == "Empty Gallon Damage Bottle")
                                                    .toList();
                                                final item = damageList[index];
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
                                                    readOnly: true,
                                                    // productId: item.productId,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            /// Pet Bottles unloading List.............
                            Consumer<DbProviderForStoreOperator>(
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
                                                  readOnly: true,
                                                  // productId: item.productId,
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
                            Consumer<DbProviderForStoreOperator>(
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
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                                                .where((item) => item.subCategoryName == "Others")
                                                .length,
                                            itemBuilder: (context, index) {
                                              final petBottlesLoadingList = value.unloadedList
                                                  .where((item) => item.subCategoryName == "Others")
                                                  .toList();
                                              final item = petBottlesLoadingList[index];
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

                            /// Serviced Products unloaded list......
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                                              return Padding(
                                                padding: EdgeInsets.only(bottom: 10),
                                                child: ProductsWidgetUnlo(
                                                  controller: item.controller,
                                                  iconData: Icons.arrow_downward_sharp,
                                                  productColor: redD0CA,
                                                  backgroundColor: Colors.white,
                                                  quantityBoxColor: whiteF7F7,
                                                  bottleText: item.productName,
                                                  packageImagePath: 'assets/icons/package-received.png',
                                                  productId: item.productId,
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
                            /// Service Cooler ..........
                            sizedBoxHT10,
                            Consumer<DbProviderForStoreOperator>(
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
                                              child: AnimatedSwitcher(
                                                duration: const Duration(milliseconds: 300),
                                                transitionBuilder: (child, animation) {
                                                  return RotationTransition(
                                                    turns: animation,
                                                    child: child,
                                                  );
                                                },
                                                child: Icon(
                                                  value.isItemExpanded("service_cooler", sectionType: "unloaded")
                                                      ? Icons.keyboard_arrow_up
                                                      : Icons.keyboard_arrow_down,
                                                  key: ValueKey(value.isItemExpanded("service_cooler", sectionType: "unloaded")),
                                                  color: black1111,
                                                  size: 20,
                                                ),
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
                                              return Padding(
                                                padding: EdgeInsets.only(bottom: 10),
                                                child: ProductsWidgetUnlo(
                                                  controller: item.controller,
                                                  iconData: Icons.arrow_downward_sharp,
                                                  productColor: redD0CA,
                                                  backgroundColor: Colors.white,
                                                  quantityBoxColor: whiteF7F7,
                                                  bottleText: item.productName,
                                                  packageImagePath: 'assets/icons/package-received.png',
                                                  productId: item.productId,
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
                      sizedBoxHT40,
                      // PrimaryButton_Widget(text: 'text', onPressed: () {
                      //   value.copyProductsToSubcategory();
                      // },),
                    ],
                  ),
                ),
              ),
            ),

            bottomNavigationBar:
            SafeArea(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child:  value.isValidating
                    ? Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5))
                    : PrimaryButton_Widget(
                  text: 'Continue',
                  onPressed: ()async {
                    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                    if (value.staffType.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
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
                        SnackBar(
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
                    bool hasPending = await provider.checkTodayPendingStockTransferExists(
                      staffTypeParam: 'Sales Executive',
                      executiveIdParam: widget.executiveId,
                    );
                    if (hasPending) {
                      String targetName = widget.executivename?.isNotEmpty == true
                          ? widget.executivename!
                          : (value.selectedExecutive.isNotEmpty
                          ? value.selectedExecutive
                          : 'Sales Executive');
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertBox_PendingTransferExists(
                            targetName: targetName,
                            staffType: 'Sales Executive',
                          );
                        },
                      );
                      return; // ⛔ STOP HERE!
                    }
                    print(widget.executiveId);
                    print("fdddddddddddddddddddddd");
                    bool yesterdayClosed = await provider.checkYesterdayStockClosedStaff(
                      context,
                      executiveId: widget.executiveId,
                    );
                    if (!yesterdayClosed) {
                      return;
                    }
                    bool isStockValid = await provider.validateAllStocksBeforeContinue(context);
                    if (!isStockValid) {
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
                        'productImage': item.productImage,
              
              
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
                        'productImage': item.productImage,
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
                        'productImage': item.productImage,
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
                      })
                          .toList();
              
                      List<Map<String, dynamic>> loadedOthersData = value.loadingList
                          .where((item) =>
                      (item.subCategoryName == "Others" ||
                          item.productCategory == "Others" ||
                          item.productCategory == "Accessories" && item.subCategoryName == "Others") &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Others',  // Force category to Others
                        'productId': item.productId,
                        'productImage': item.productImage,
                      })
                          .toList();
              
                      List<Map<String, dynamic>> unloadedOthersData = value.unloadedList
                          .where((item) =>
                      (item.subCategoryName == "Others" ||
                          item.productCategory == "Others" ||
                          item.productCategory == "Accessories" && item.subCategoryName == "Others") &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Others',
                        'productId': item.productId,
                        'productImage': item.productImage,
                      })
                          .toList();
                      List<Map<String, dynamic>> unloadedServiceCoolerData = value.unloadedList
                          .where((item) =>
                      item.subCategoryName == "Service Cooler" &&
                          (int.tryParse(item.controller.text) ?? 0) > 0)
                          .map((item) => {
                        'productName': item.productName,
                        'quantity': int.tryParse(item.controller.text) ?? 0,
                        'productCategory': 'Service',
                        'productId': item.productId,
                        'productImage': item.productImage,
                      })
                          .toList();
                      List<Map<String, dynamic>> unloadedDamageData = value.unloadedList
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
                        if (item.productName == "Others" && item.additionalController != null)
                          'remark': item.additionalController!.text,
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
                        callNext(StockTransferDetailPage(
                            addedByName: widget.addedByName,
                            addedById: widget.addedById,
                            addedByPhone: widget.addedByPhone,executiveName: '',routeNumber: '',from: '',type:value.staffType), context);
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

          );
        });
  }
}



class DetailsPageStockTransferForRoute extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String routeId;
  DetailsPageStockTransferForRoute({
    super.key, this.routeNumber,required this
      .addedById,required this.addedByName,required this.addedByPhone,required this.routeId
  });

  final String? routeNumber;

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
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
              body: SafeArea(
                child: Consumer<DbProviderForStoreOperator>(
                    builder: (context1,value,child) {
                      return SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          child: Column(
                            children: [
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
                                bottleText: value.filledFiveGallonList.isNotEmpty
                                    ? value.filledFiveGallonList.first.productName
                                    : 'loading.....',
                                packageImagePath: 'assets/icons/package-received.png',
                                bottleType: "FILLED",
                                // productId:value.fiveGallonList.first.productId  ,
                              ),
                              sizedBoxHT10,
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
                                    /// Pet Bottles List.............
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                                      value.toggleItemExpansion("cupholder",sectionType: "loaded");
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
                                                          value.isItemExpanded("cupholder",sectionType: "loaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("Tissue",sectionType: "loaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.isItemExpanded("cupholder",sectionType: "loaded"))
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    Consumer<DbProviderForStoreOperator>(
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
                                    BottleInputWidget(
                                      controller: value.loadedEmptyFiveGallonBottleController,
                                      backgroundColor: greenFFBA,
                                      bottleImagePath: 'assets/bottleEmpty_Img.png',
                                      quantityBoxColor: greenFFD9,
                                      bottleText: value.emptyFiveGallonList.isNotEmpty
                                          ? value.emptyFiveGallonList.first.productName
                                          : 'Loading...',
                                      packageImagePath: 'assets/icons/package-received.png',
                                      // bottleType: "EMPTY",
                                      // productId: '',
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
                                  Spacer(),
                                  Expanded(
                                    child: Consumer<DbProviderForStoreOperator>(
                                      builder: (context, provider, child) {
                                        return GestureDetector(
                                          onTap: provider.isLoadingStock
                                              ? null
                                              : () => provider.onCurrentStockButtonPressed(context),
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
                              sizedBoxHT15,
                              BottleInputWidget(
                                controller: value.unloadedFiveGallonBottleController,
                                backgroundColor: redD0CA,
                                bottleImagePath: 'assets/bottleFilled_Img.png',
                                quantityBoxColor: redDFDB,
                                bottleText: value.filledFiveGallonList.isNotEmpty
                                    ? value.filledFiveGallonList.first.productName
                                    : 'loading.....',
                                packageImagePath: 'assets/icons/package-received.png',
                                // readOnly: true,
                                // bottleType: "FILLED",
                                // productId:value.fiveGallonList.first.productId  ,
                              ),
                              sizedBoxHT10,
                              BottleInputWidget(
                                controller: value.unloadedEmptyFiveGallonBottleController,
                                backgroundColor: redD0CA,
                                bottleImagePath: 'assets/bottleEmpty_Img.png',
                                quantityBoxColor: redDFDB,
                                bottleText: value.emptyFiveGallonList.isNotEmpty
                                    ? value.emptyFiveGallonList.first.productName
                                    : 'Loading...',
                                packageImagePath: 'assets/icons/package-received.png',
                                // readOnly: true,
                                // bottleType: "EMPTY",
                                // productId: '',
                              ),
                              sizedBoxHT10,
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(23),
                                ),
                                child: InkWell(
                                  onTap: value.toggleDropdown2,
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
                              ),
                              if (value.isDropdownVisible2)
                                Column(
                                  children: [
                                    ///filled damage bottle .........
                                    sizedBoxHT5,
                                    Consumer<DbProviderForStoreOperator>(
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
                                    sizedBoxHT10,
                                    ///empty damage bottle .........
                                    Consumer<DbProviderForStoreOperator>(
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
                                                    "5 Gallon Empty Damage Bottle",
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
                                                  child: SizedBox(
                                                    child: ListView.builder(
                                                      shrinkWrap: true,
                                                      physics: NeverScrollableScrollPhysics(),
                                                      itemCount: value.unloadedList
                                                          .where((item) => item.productCategory == "Empty Gallon Damage Bottle")
                                                          .length,
                                                      itemBuilder: (context, index) {
                                                        final damageList = value.unloadedList
                                                            .where((item) => item.productCategory == "Empty Gallon Damage Bottle")
                                                            .toList();
                                                        final item = damageList[index];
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
                                                            readOnly: true,
                                                            // productId: item.productId,
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                
                                    /// Pet Bottles unloading List.............
                                    Consumer<DbProviderForStoreOperator>(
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
                                                    Container(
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
                                    Consumer<DbProviderForStoreOperator>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: GestureDetector(
                                            onTap: () =>  value.toggleItemExpansion("hot", sectionType: "unloaded"),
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
                                                    Container(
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
                                                            readOnly: true,
                                                            // productId: item.productId,
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
                                      builder: (context, value, child) {
                                        return Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: GestureDetector(
                                            onTap: () =>  value.toggleItemExpansion("mini", sectionType: "unloaded"),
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
                                                    Container(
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
                                                            readOnly: true,
                                                            // productId: item.productId,
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                                        .where((item) => item.subCategoryName  =="Cup holder")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName  == "Cup holder")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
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
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                                        .where((item) => item.subCategoryName == "Others")
                                                        .length,
                                                    itemBuilder: (context, index) {
                                                      final petBottlesLoadingList = value.unloadedList
                                                          .where((item) => item.subCategoryName == "Others")
                                                          .toList();
                                                      final item = petBottlesLoadingList[index];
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
                                    /// Serviced Products unloaded list......
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidgetUnlo(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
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
                                    /// Service Cooler ..........
                                    sizedBoxHT10,
                                    Consumer<DbProviderForStoreOperator>(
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
                                                      child: AnimatedSwitcher(
                                                        duration: const Duration(milliseconds: 300),
                                                        transitionBuilder: (child, animation) {
                                                          return RotationTransition(
                                                            turns: animation,
                                                            child: child,
                                                          );
                                                        },
                                                        child: Icon(
                                                          value.isItemExpanded("service_cooler", sectionType: "unloaded")
                                                              ? Icons.keyboard_arrow_up
                                                              : Icons.keyboard_arrow_down,
                                                          key: ValueKey(value.isItemExpanded("service_cooler", sectionType: "unloaded")),
                                                          color: black1111,
                                                          size: 20,
                                                        ),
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
                                                      return Padding(
                                                        padding: EdgeInsets.only(bottom: 10),
                                                        child: ProductsWidgetUnlo(
                                                          controller: item.controller,
                                                          iconData: Icons.arrow_downward_sharp,
                                                          productColor: redD0CA,
                                                          backgroundColor: Colors.white,
                                                          quantityBoxColor: whiteF7F7,
                                                          bottleText: item.productName,
                                                          packageImagePath: 'assets/icons/package-received.png',
                                                          productId: item.productId,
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
                              sizedBoxHT40
                            ],
                          ),
                        ),
                      );
                    }
                ),
              ),
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  /// details page stock transfer
                  child:   value.isValidating
                      ? Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5))
                      :PrimaryButton_Widget(
                    text: 'Continue',
                    onPressed: () async{
                      final provider = Provider.of<DbProviderForStoreOperator>(
                          context,
                          listen: false);

                      // Check if staffType is selected
                      if (value.staffType.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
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
                          SnackBar(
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
                      bool hasPending = await provider.checkTodayPendingStockTransferExists(
                        staffTypeParam: 'Route',
                        routeIdParam: routeId,
                      );
                      if (hasPending) {
                        String currentRoute = value.selectedRoute.isNotEmpty ? value.selectedRoute : '';
                        String targetName = currentRoute.isNotEmpty ? "Route $currentRoute" : "Route";
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertBox_PendingTransferExists(
                              targetName: targetName,
                              staffType: 'Route',
                            );
                          },
                        );
                        return; // ⛔ STOP HERE!
                      }
                      print(routeId);
                      print("ffffffffffffffffffff");
                      bool yesterdayClosed = await provider.checkYesterdayStockClosedStaff(
                        context,
                        routeId: routeId,
                      );
                      if (!yesterdayClosed) {
                        return;
                      }
                      bool isStockValid = await provider.validateAllStocksBeforeContinue(context);
                      if (!isStockValid) {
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
                          'productImage': item.productImage,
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
                          'productImage': item.productImage,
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
                          'productImage': item.productImage,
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
                        })
                            .toList();
                
                        List<Map<String, dynamic>> loadedOthersData = value.loadingList
                            .where((item) =>
                        (item.subCategoryName == "Others" ||
                            item.productCategory == "Others" ||
                            item.productCategory == "Accessories" && item.subCategoryName == "Others") &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity': int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Others',  // Force category to Others
                          'productId': item.productId,
                          'productImage': item.productImage,
                        })
                            .toList();
                
                        List<Map<String, dynamic>> unloadedOthersData = value.unloadedList
                            .where((item) =>
                        (item.subCategoryName == "Others" ||
                            item.productCategory == "Others" ||
                            item.productCategory == "Accessories" && item.subCategoryName == "Others") &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity': int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Others',  // Force category to Others
                          'productId': item.productId,
                          'productImage': item.productImage,
                        })
                            .toList();
                        List<Map<String, dynamic>> unloadedServiceCoolerData = value.unloadedList
                            .where((item) =>
                        item.subCategoryName == "Service Cooler" &&
                            (int.tryParse(item.controller.text) ?? 0) > 0)
                            .map((item) => {
                          'productName': item.productName,
                          'quantity': int.tryParse(item.controller.text) ?? 0,
                          'productCategory': 'Service',
                          'productId': item.productId,
                          'productImage': item.productImage,
                        })
                            .toList();
                        List<Map<String, dynamic>> unloadedDamageData = value.unloadedList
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
                          if (item.productName == "Others" && item.additionalController != null)
                            'remark': item.additionalController!.text,
                        }
                
                        )
                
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
                              product['productCategory']?.toString() != 'Pet Bottles' &&
                              product['productCategory']?.toString() != 'Accessories' &&
                              product['productCategory']?.toString() != 'Others')
                              .toList(),
                          ...loadedPetBottleData,
                          ...loadedAccessoriesData,
                          ...loadedOthersData,
                        ];
                
                        // Update the UNLOADED list in otherProducts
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
                         callNext(StockTransferDetailPage(
                             addedByName: addedByName,
                             addedById: addedById,
                             addedByPhone: addedByPhone,executiveName: '',routeNumber: '',from: '',type:value.staffType), context);
                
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


          );
        }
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
    this.readOnly = false,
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
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// -------------------------------------------------------------
// ⚠️ ALERT BOX: PENDING STOCK TRANSFER EXISTS (STORE OPERATOR)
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
            // 🔴 1. Red Warning Icon
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFECACA),
                  width: 3,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFDC2626),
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
              color: Color(0xFF1E293B),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),

            // 🚨 3. Highlighted Card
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

            // ℹ️ 4. Clear Instructions
            const Text_Widget(
              text:
              'Please approve or complete the pending transfer before adding a new one.',
              fontSize: 13,
              fontweight: FontWeight.w500,
              color: Color(0xFF475569),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // 🔴 5. Action Button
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