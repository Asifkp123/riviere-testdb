import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../Widgets/specialOrderSection.dart';

class stockTranscferWithContinue2_ForStoreOperator extends StatelessWidget {
  const stockTranscferWithContinue2_ForStoreOperator({super.key});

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

    TextEditingController routeController = TextEditingController();

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(children: [
            sizedBoxHT5,
            Align(
              alignment: Alignment.centerLeft,
              child: Text_Widget(
                text: "Routes",
                fontSize: 12,
                fontweight: wt400,
                color: grey5454,
              ),
            ),

            //Route DropDown
            sizedBoxHT8,
            Container(
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14)
              ),
              child: Consumer<StoreManagerProvider>(
                builder: (context, provider, child) {
                  return Autocomplete<String>(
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
                          suffixIcon: provider.selectedRoute.isEmpty
                              ? GestureDetector(
                            onTap: () {
                              fieldFocusNode.requestFocus();
                            },
                            child: const Icon(Icons.keyboard_arrow_down,
                                color: grey5454),
                          )
                              : GestureDetector(
                            onTap: () {
                              provider.clearSelectedRoute();
                              fieldTextEditingController.clear();
                            },
                            child: const Icon(Icons.clear,size: 19, color: grey5454),
                          ),
                        ),
                        style: TextStyle(fontWeight: wt400, fontSize: 14),
                      );
                    },
                    onSelected: (String selection) {
                      provider.setSelectedRoute(selection);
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
            ),


            // Padding(
            //   padding: const EdgeInsets.symmetric(vertical: 10),
            //   child: Container(
            //     padding:
            //         const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            //     decoration: BoxDecoration(
            //       color: whiteFFFF,
            //       borderRadius: BorderRadius.circular(8),
            //     ),
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Text_Widget(
            //           text:
            //               'Selected Route: ${storeManagerProvider.selectedRoute}',
            //           fontSize: font16,
            //           fontweight: wt600,
            //           color: black1111,
            //         ),
            //         GestureDetector(
            //           onTap: () {
            //             storeManagerProvider.clearSelectedRoute();
            //             routeController.clear();
            //           },
            //           child: Icon(Icons.clear, color: black1111),
            //         )
            //       ],
            //     ),
            //   ),
            // ),



            sizedBoxHT10,
            if (storeManagerProvider.selectedRoute != '') ...[
              SpecialOrderRequestForStoreOperator(
                backgroundColor: whiteFFFF,
                itemBackgroundColor: whiteF7F7,
              ),
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: Colors.green,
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
              const BottleInputWidget(
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT20,
              InkWell(
                onTap: storeManagerProvider.toggleDropdown,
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
                        onTap: storeManagerProvider.toggleDropdown,
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 15,
                          child: Center(
                            child: Icon(
                              storeManagerProvider.isDropdownVisible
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
              if (storeManagerProvider.isDropdownVisible)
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
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        List<String> productNames = [
                          '220 ml x 1 Carton',
                          '330 ml x 24 Pcs',
                          '500 ml x 24 Pcs',
                          '1.5 Ltr x 12 Pcs'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            iconData: Icons.arrow_upward_outlined,
                            productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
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
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        List<String> productNames = [
                          'Hot & Cool Dispenser',
                          'Bottle Rak',
                          'Mini Water Dispenser',
                          'Manual Pump',
                          'Tissue 1*5 150 double ply'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            iconData: Icons.arrow_upward_outlined,
                            productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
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
              const BottleInputWidget(
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: 'Filled Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              const BottleInputWidget(
                backgroundColor: redD0CA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: redDFDB,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              InkWell(
                onTap: storeManagerProvider.toggleDropdown2,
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
                        onTap: storeManagerProvider.toggleDropdown2,
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 15,
                          child: Center(
                            child: Icon(
                              storeManagerProvider.isDropdownVisible2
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
              if (storeManagerProvider.isDropdownVisible2)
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
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        List<String> productNames = [
                          '220 ml x 1 Carton',
                          '330 ml x 24 Pcs',
                          '500 ml x 24 Pcs',
                          '1.5 Ltr x 12 Pcs'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            iconData: Icons.arrow_downward_sharp,
                            productColor: redD0CA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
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
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        List<String> productNames = [
                          'Hot & Cool Dispenser',
                          'Bottle Rak',
                          'Mini Water Dispenser',
                          'Manual Pump',
                          'Tissue 1*5 150 double ply'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: ProductsWidget(
                            iconData: Icons.arrow_downward_sharp,
                            productColor: redD0CA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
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
          ]),
        ),
      ),
      bottomNavigationBar: storeManagerProvider.selectedRoute != ''
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              const stockTransfer3_ForStoreOperator()));
                },
                height: height / 18,
                width: 365,
              ),
            )
          : null,

    );
  }
}
