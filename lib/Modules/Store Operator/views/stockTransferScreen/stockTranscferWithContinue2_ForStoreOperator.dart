import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../StockTransferDetalPage.dart';
import '../../Widgets/specialOrderSection.dart';
import '../../modals/class.dart';

class stockTranscferWithContinue2_ForStoreOperator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  stockTranscferWithContinue2_ForStoreOperator(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
final isWeb=width>600;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(children: [
              sizedBoxHT5,

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        print("fsdfsdfsdfds");
                        value.clearControllers();
                        value.selectStaffType('Route');
                      },
                      child: Container(
                        height: isWeb?50:40,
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
                      onTap: () {
                        value.clearControllers();
                        value.selectStaffType('Sales Executive');
                      },
                      child: Container(
                        height: isWeb?50:40,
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

              //Route DropDown
              sizedBoxHT8,
              value.staffType == 'Sales Executive'
                  ? SalesExecutiveDropdown()
                  : RouteSelectionWidget(width: width),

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
                                        fontSize:isWeb?16: 13,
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
                BottleInputWidgetUnlo(
                  controller: value.unloadedFiveGallonBottleController,
                  backgroundColor: redD0CA,
                  bottleImagePath: 'assets/bottleFilled_Img.png',
                  quantityBoxColor: redDFDB,
                  bottleText: value.filledFiveGallonList.isNotEmpty
                      ? value.filledFiveGallonList.first.productName
                      : 'loading.....',
                  packageImagePath: 'assets/icons/package-received.png',
                  bottleType: "FILLED",
                  // readOnly: true,
                  // productId: value.fiveGallonList.first.productId,
                ),
                sizedBoxHT10,
                BottleInputWidgetUnlo(
                  controller: value.unloadedEmptyFiveGallonBottleController,
                  backgroundColor: redD0CA,
                  bottleImagePath: 'assets/bottleEmpty_Img.png',
                  quantityBoxColor: redDFDB,
                  bottleText: value.emptyFiveGallonList.isNotEmpty
                      ? value.emptyFiveGallonList.first.productName
                      : 'Loading...',
                  packageImagePath: 'assets/icons/package-received.png',
                  bottleType: "EMPTY",
                  // readOnly: true,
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
                                  ),
                                // if (value.isItemExpanded("othersFive"))
                                //   Padding(
                                //     padding: EdgeInsets.only(bottom: 2),
                                //     child: smallTextFiled(
                                //       controller: value.othersValue,
                                //       iconData: Icons.arrow_downward_sharp,
                                //       productColor: redD0CA,
                                //       backgroundColor: Colors.white,
                                //       quantityBoxColor: whiteF7F7,
                                //       bottleText: "Others",
                                //       packageImagePath: 'assets/icons/package-received.png',
                                //       showAdditionalTextField: true,
                                //       additionalController: value.othersSub,
                                //       additionalHint: 'Type here',
                                //     ),
                                //   )
                              ],
                            ),
                          );
                        },
                      ),
                      sizedBoxHT10,

                      ///empty damage bottle ......... operator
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
                                          child: ProductsWidgetUnlo(
                                            controller: item.controller,
                                            iconData: Icons.arrow_downward_sharp,
                                            productColor: redD0CA,
                                            backgroundColor: Colors.white,
                                            quantityBoxColor: whiteF7F7,
                                            bottleText: item.productName,
                                            packageImagePath:
                                            'assets/icons/package-received.png',
                                            productId: item.productId,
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
                              onTap: () =>  value.toggleItemExpansion("hot",sectionType: "unloaded"),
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
                              onTap: () =>  value.toggleItemExpansion("mini",sectionType: "unloaded"),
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
                                          child: ProductsWidgetUnlo(
                                            controller: item.controller,
                                            iconData: Icons.arrow_upward_outlined,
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
            ]),
          ),
        ),

        bottomNavigationBar: value.selectedRoute != '' || value.staffType != ''
            ? Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child:  value.isValidating
              ? Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5))
              : PrimaryButton_Widget(
            text: 'Continue',
            onPressed: () async{
              final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
              String? currentExecutiveId = provider.selectedExecutiveDetails?.staffId ?? '';
              String? currentRouteNumber = provider.selectedRouteId;
              print("Current Route id: $currentRouteNumber");
              print("Current Executive ID: $currentExecutiveId");
              print("Selected Staff Type: ${value.staffType}");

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
              bool hasPending = await provider.checkTodayPendingStockTransferExists();
              if (hasPending) {
                String currentRoute = value.selectedRoute;
                String targetName = value.staffType == 'Sales Executive'
                    ? (value.selectedExecutive.isNotEmpty
                    ? value.selectedExecutive
                    : 'Sales Executive')
                    : (currentRoute.isNotEmpty ? "Route $currentRoute" : "Route");
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertBox_PendingTransferExists(
                      targetName: targetName,
                      staffType: value.staffType,
                    );
                  },
                );
                return;
              }
              bool yesterdayClosed = await provider.checkYesterdayStockClosed(
                  context,
                  value.staffType,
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
                  'ITEM_CODE': item.itemCode,
                })
                    .toList();

                // Process loaded accessories - only if they have quantity > 0
                List<Map<String, dynamic>> loadedAccessoriesData = value
                    .loadingList
                    .where((item) =>
                item.productCategory == "Accessories" &&
                    item.productCategory != "Others" && // Exclude Others from Accessories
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
                  'ITEM_CODE': item.itemCode,
                })
                    .toList();

                List<Map<String, dynamic>> unloadedAccessoriesData = value
                    .unloadedList
                    .where((item) =>
                item.productCategory == "Accessories" &&
                    item.productCategory != "Others" && // Exclude Others from Accessories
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
                  'ITEM_CODE': item.itemCode,
                })
                    .toList();
                List<Map<String, dynamic>> loadedServiceCoolerData = value.loadingList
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
                  'ITEM_CODE': item.itemCode,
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
                  'ITEM_CODE': item.itemCode,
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
                  'ITEM_CODE': item.itemCode,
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
                      product['productCategory']?.toString() != 'Others' &&
                      product['productCategory']?.toString() != 'Service')
                      .toList(),
                  ...loadedPetBottleData,
                  ...loadedAccessoriesData,
                  ...loadedOthersData,
                  ...loadedServiceCoolerData,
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
                print("Unloaded Damage Data: $unloadedDamageData");
                print("Empty Damage items in list: ${value.unloadedList.where((item) => item.productCategory == "Empty Gallon Damage Bottle").length}");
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

  @override
  void initState() {
    super.initState();

    // Load routes only once when the widget initializes
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (!_routesLoaded) {
    //     final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    //     String userRegion = provider.currentStaffDetails?.staffRegion ?? "";
    //     if (userRegion.isNotEmpty) {
    //       provider.loadRoutesForRegion(userRegion);
    //       _routesLoaded = true;
    //     }
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<DbProviderForStoreOperator>(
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
              final parentValue = Provider.of<DbProviderForStoreOperator>(context, listen: false);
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
                    fontSize: isWeb?16:14,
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
                style: TextStyle(fontWeight: wt400, fontSize: isWeb?16:14),
              );
            },
            onSelected: (String selection) async {
              // bool isClosed = await provider.isRouteClosedToday(selection);
              //
              // if (isClosed) {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //       SnackBar(content: Text("Route already closed today"),backgroundColor: Colors.red,)
              //   );
              //   provider.resetSelections();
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
class SalesExecutiveDropdown extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  SalesExecutiveDropdown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
      builder: (context, provider, child) {
        // Get the current region from provider
        String currentRegion = provider.currentStaffDetails?.staffRegion ?? '';

        // Get the list of sales executives for this region
        List<StaffDetailsClass> salesExecutives =
            provider.regionSalesExecutives[currentRegion] ?? [];

        // Get list of sales executive names for dropdown
        List<String> executiveNames =
            salesExecutives.map((exec) => exec.staffName).toList();

        if (executiveNames.isEmpty) {
          executiveNames = ['No sales executives found'];
        }

        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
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
            onSelected: (String selection) async {
              provider.selectExecutive(selection);
              // if (provider.selectedExecutiveDetails?.staffId != null) {
              //   bool isClosed = await provider.isExecutiveClosedToday(provider.selectedExecutiveDetails!.staffId);
              //   if (isClosed) {
              //     ScaffoldMessenger.of(context).showSnackBar(
              //         SnackBar(content: Text("Executive already closed today"),backgroundColor: Colors.red,)
              //     );
              //     provider.resetSelectionsExe();
              //     return;
              //   }
              // }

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
                                        fontWeight: wt500, color: grey5454)),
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
                        contentPadding: const EdgeInsets.symmetric(vertical: 6,),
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
                          size: 18,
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
    this.showAdditionalTextField = false, // Default false
    this.additionalController,
    this.additionalHint = 'Type here',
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

                if (showAdditionalTextField)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 90,
                        minHeight: 28,
                        maxHeight: 35,
                      ),
                      child: TextField(
                        controller: additionalController,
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
                          contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        ),
                        style: const TextStyle(fontSize: 12),
                      ),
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
                      // onChanged: (value) {
                      //   if (onChanged != null) {
                      //     onChanged!(value);
                      //   }
                      //
                      //   if (value.isNotEmpty && value.trim().isNotEmpty) {
                      //     if (bottleType != null) {
                      //       provider.checkBottleStockRealTime(bottleType!, value, context);
                      //     }
                      //     else if (productId != null) {
                      //       provider.checkProductStockRealTime(productId!, bottleText, value, context);
                      //     }
                      //   }
                      // },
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
                        contentPadding: const EdgeInsets.symmetric(vertical: 6,),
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

class ProductsWidgetUnlo extends StatelessWidget {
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
  const ProductsWidgetUnlo({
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

                        if (productId != null) {
                          provider.markManual(productId!);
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
                          size: 18,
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