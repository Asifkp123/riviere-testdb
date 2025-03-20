import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/stockTransfer3_ForStoreManager.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/storeManagerProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../widgets/loadingUnloading_DropdownContainers.dart';
import '../../../widgets/search_DropdownWidgets.dart';
import '../../Inventory/widgets/inventorywidgets.dart';

// ignore: camel_case_types
class StockTransferWithContinue2_ForStoreManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   StockTransferWithContinue2_ForStoreManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    List<String> generateRoutes() {
      return List.generate(
        55,
        (index) => 'Route-${101 + index}',
      );
    }

    List<Map<String, String>> petBottlesData = [
      {
        'data1': '0',
        'icon': 'assets/icons/package-sent.png',
        'productName': '330 ml'
      },
      {
        'data1': '30',
        'icon': 'assets/icons/package-sent.png',
        'productName': '500 ml'
      },
      {
        'data1': '50',
        'icon': 'assets/icons/package-sent.png',
        'productName': '1.5 Ltr'
      },
    ];
    List<Map<String, String>> accessoriesData = [
      {
        'data1': '0',
        'icon': 'assets/icons/package-sent.png',
        'productName': 'Hot & Cool Dispenser'
      },
      {
        'data1': '30',
        'icon': 'assets/icons/package-sent.png',
        'productName': 'Mini Water Dispenser'
      },
      {
        'data1': '30',
        'icon': 'assets/icons/package-sent.png',
        'productName': 'Manual Pump'
      },
      {
        'data1': '50',
        'icon': 'assets/icons/package-sent.png',
        'productName': 'Bottle Rak'
      },
    ];

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              // Consumer<StoreManagerProvider>(
              //   builder: (context, routeProvider, child) {
              //     return SearchableRouteDropdown(
              //       routes: SearchableRouteDropdown.generateRoutes(),
              //       onRouteSelected: (route) {
              //         print('Selected Route: $route');
              //       },
              //     );
              //   },
              // ),
              sizedBoxHT10,

              Container(
                color: whiteFFFF,
                child: Autocomplete<String>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    return generateRoutes()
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
                    return TextField(
                      textAlign: TextAlign.left,
                      focusNode: fieldFocusNode,
                      controller: fieldTextEditingController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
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
                            fieldFocusNode.requestFocus();
                          },
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: grey5454),
                        ),
                      ),
                      style: TextStyle(fontWeight: wt400, fontSize: 14),
                    );
                  },
                  onSelected: (String selection) {
                    print("Selected route: $selection");
                  },
                  optionsViewBuilder: (BuildContext context,
                      AutocompleteOnSelected<String> onSelected,
                      Iterable<String> options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        child: Container(
                          width: width - 30,
                          height: 200,
                          color: Colors.white,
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
                ),
              ),

              sizedBoxHT10,
              _sectionHeader('Loading'),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/icons/filledGallonBottle.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/icons/emptyGallonBottle.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible,
                storeManagerProvider.toggleDropdown,
              ),
              if (storeManagerProvider.isDropdownVisible)
                Column(
                  children: [
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: petBottlesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = petBottlesData[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: true,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!,
                            bgColor: greenFFBA,
                            productName: item['productName']!,
                          ),
                        );
                      },
                    ),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: 16,
                          fontweight: wt400,
                        )),
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: accessoriesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = accessoriesData[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: true,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!,
                            bgColor: greenFFBA,
                            productName: item['productName']!,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              sizedBoxHT15,
              _sectionHeader('Unloading'),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/icons/filledGallonBottle.png',
                quantityBoxColor: redDFDB,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/icons/emptyGallonBottle.png',
                quantityBoxColor: redDFDB,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible2,
                storeManagerProvider.toggleDropdown2,
              ),
              if (storeManagerProvider.isDropdownVisible2)
                Column(
                  children: [
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: petBottlesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = petBottlesData[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: false,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!,
                            bgColor: redD0CA,
                            productName: item['productName']!,
                          ),
                        );
                      },
                    ),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: 16,
                          fontweight: wt400,
                        )),
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: accessoriesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = accessoriesData[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: false,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!,
                            bgColor: redD0CA,
                            productName: item['productName']!,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              sizedBoxHT25,
              PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {
                  callNext(stockTransfer3_ForStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                },
                height: height / 18,
                width: 365,
              ),
              sizedBoxWT40,
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      children: [
        Text_Widget(
          text: title,
          fontSize: font22,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }

  Widget _dropdownRow(
      BuildContext context, String title, bool isVisible, VoidCallback toggle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text_Widget(
          text: title,
          fontSize: font16,
          fontweight: wt400,
          color: black1111,
        ),
        InkWell(
          onTap: toggle,
          child: isVisible
              ? Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: grey5454),
                  ),
                  child: const Icon(Icons.keyboard_arrow_up_rounded,
                      color: black1111),
                )
              : Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: grey5454),
                  ),
                  child: const Icon(Icons.keyboard_arrow_down_rounded),
                ),
        )
      ],
    );
  }
}
