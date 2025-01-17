import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../widget/CustomBottleInputWidget.dart';

class ProductDistributionScreen extends StatelessWidget {
  const ProductDistributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Product Distribution'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              sizedBoxHT15,
              Container(
                //height: height / 20.4,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  label: "Sales Executive", fontSize: 14,
                  textColor: black0000,
                  fontWeight: FontWeight.w500,
                  items: ['Executive 1', 'Executive 2', 'Executive 3'],
                  // hint:'Rainbow Water LLC' ,
                ),
              ),
              sizedBoxHT15,
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: Colors.green,

                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Provide',
                    fontSize: font16,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT10,
              const CustomBottleInputWidget(
                backgroundColor: whiteFFFF,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greyF4F4,
                bottleText: 'Filled Five Gallon Bottle',

              ),
              sizedBoxHT10,
              const CustomBottleInputWidget(
                backgroundColor: whiteFFFF,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greyF4F4,
                bottleText: 'Empty Five Gallon Bottle',
              ),
              sizedBoxHT20,
              InkWell(
                // onTap: storeManagerProvider.toggleDropdown,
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
                        // onTap: storeManagerProvider.toggleDropdown,
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 15,
                          child: Center(
                            child: Icon(
                              // storeManagerProvider.isDropdownVisible
                              //     ? Icons.keyboard_arrow_up
                              //     :
                            Icons.keyboard_arrow_down,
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
              // if (storeManagerProvider.isDropdownVisible)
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
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        List<String> productNames = [

                          '350 Ml',
                          '500 Ml',
                          '1 L'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: CustomBottleInputWidget(
                            // iconData: Icons.arrow_downward_sharp,
                            // productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
                            bottleImagePath: 'assets/petBottles/petBottle.png',
                            // packageImagePath: 'assets/icons/package-received.png',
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
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        List<String> productNames = [
                          'Dispenser',
                          'Cooler',
                          'Bottle Rak',
                          'Cup Older',

                        ];
                        List<String>productImage=[
                          'assets/dispenser_Img.png',
                          'assets/cooler.png',
                          'assets/bottleRak.png',
                          'assets/cupOlder.png'
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: CustomBottleInputWidget(
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
                             bottleImagePath: productImage[index],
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
                    color: grey5D5D,
                  ),
                  Text_Widget(
                    text: 'Return',
                    fontSize: font16,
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
                // onTap: storeManagerProvider.toggleDropdown2,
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
                        // onTap: storeManagerProvider.toggleDropdown2,
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 15,
                          child: Center(
                            child: Icon(
                              // storeManagerProvider.isDropdownVisible2
                              //     ? Icons.keyboard_arrow_up
                              //     :
                              Icons.keyboard_arrow_down,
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
              // if (storeManagerProvider.isDropdownVisible2)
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
                            productColor: greenFFBA,
                            backgroundColor: Colors.white,
                            quantityBoxColor: whiteF7F7,
                            bottleText: productNames[index],
                            packageImagePath: 'assets/icons/package-received.png',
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
                            packageImagePath: 'assets/icons/package-received.png',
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
    );
  }
}
