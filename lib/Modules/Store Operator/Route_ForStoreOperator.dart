import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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

class Route_ForStoreOperator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   Route_ForStoreOperator({super.key, this.routeName,required this.addedById,required this.addedByName,required this.addedByPhone});
  final String? routeName;
  // bool _isDropdownVisible = false;
  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: routeName ?? "Route",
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
                  Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: Colors.green,
                  ),
                  sizedBoxWT5,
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
                  sizedBoxWT5,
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
                    builder: (_) =>  StockTransferDetailPage(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,)));
          },
          height: height / 18,
          width: 365,
        ),
      ),
    );
  }
}
