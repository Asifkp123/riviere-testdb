import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Store Manager/views/Inventory/widgets/inventorywidgets.dart';

class Route_ForStoreOperator extends StatefulWidget {
  const Route_ForStoreOperator({super.key});

  @override
  State<Route_ForStoreOperator> createState() => _Route_ForStoreOperatorState();
}

class _Route_ForStoreOperatorState extends State<Route_ForStoreOperator> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  bool _isDropdownVisible2 = false;

  void _toggleDropdown1() {
    setState(() {
      _isDropdownVisible2 = !_isDropdownVisible2;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Route',
        onBackPressed: () {
          Navigator.pop(context);
        },
        // onBackPressed: () {
        //   Navigator.pushReplacement(context,
        //       MaterialPageRoute(builder: (_) => RouteScreen_StoreOperator()));
        // },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Text_Widget(
                      text: 'Route -105',
                      fontSize: font16,
                      fontweight: wt600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: Colors.green,
                  ),
                  Text_Widget(
                    text: 'Loading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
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
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: _toggleDropdown,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible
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
              if (_isDropdownVisible)
                Column(
                  children: [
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
              sizedBoxHT15,
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_down_circle_fill,
                  ),
                  Text_Widget(
                    text: 'Unloading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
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
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: _toggleDropdown1,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible2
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
              if (_isDropdownVisible2)
                Column(
                  children: [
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
              sizedBoxWT40,
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: PrimaryButton_Widget(
          text: 'Continue',
          onPressed: () {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => const stockTransfer3_ForStoreOperator()));
          },
          height: height / 18,
          width: 365,
        ),
      ),
    );
  }
}
