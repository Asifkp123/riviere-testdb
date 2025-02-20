import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import '../../widgets/CustomBottleInputWidget.dart';

class ProductDistributionScreen extends StatelessWidget {
  const ProductDistributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sePro = Provider.of<SalesExecutiveHomeScreenProvider>(context);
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
                  onTap: sePro.togglePrimaryDropdown,
                  child: Container(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Other Products",
                          fontSize: font16,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        InkWell(
                          onTap: sePro.togglePrimaryDropdown,
                          child: CircleAvatar(
                            backgroundColor: whiteFFFF,
                            radius: 15,
                            child: Center(
                              child: Icon(
                                sePro.isPrimaryDropdownVisible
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
                if (sePro.isPrimaryDropdownVisible)
                  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: "Pet Bottles",
                          fontSize: font12,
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
                              backgroundColor: Colors.white,
                              quantityBoxColor: whiteF7F7,
                              bottleText: productNames[index],
                              bottleImagePath:
                                  'assets/petBottles/petBottle.png',
                            ),
                          );
                        },
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: "Accessories",
                          fontSize: font12,
                          fontweight: wt400,
                          color: grey5454,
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
                          List<String> productImage = [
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
                  height: 15,
                ),
                Divider(),
                SizedBox(
                  height: 15,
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
                sizedBoxHT15,
                const CustomBottleInputWidget(
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleImagePath: 'assets/bottleFilled_Img.png',
                  bottleText: '5 Gallon Bottle',
                ),
                sizedBoxHT10,
                const CustomBottleInputWidget(
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleImagePath: 'assets/bottleEmpty_Img.png',
                  bottleText: 'Empty Five Gallon Bottle',
                ),
                sizedBoxHT10,
                InkWell(
                  onTap: sePro.toggleSecondaryDropdown,
                  child: Container(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Other Products",
                          fontSize: font16,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        InkWell(
                          onTap: sePro.toggleSecondaryDropdown,
                          child: CircleAvatar(
                            backgroundColor: whiteFFFF,
                            radius: 15,
                            child: Center(
                              child: Icon(
                                sePro.isSecondaryDropdownVisible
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
                if (sePro.isSecondaryDropdownVisible)
                  Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: "Pet Bottles",
                          fontSize: font12,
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
                              backgroundColor: Colors.white,
                              quantityBoxColor: whiteF7F7,
                              bottleText: productNames[index],
                              bottleImagePath:
                                  'assets/petBottles/petBottle.png',
                            ),
                          );
                        },
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: "Accessories",
                          fontSize: font12,
                          fontweight: wt400,
                          color: grey5454,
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
                          List<String> productImage = [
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
                sizedBoxHT65
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          height: 41,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  // callNextReplacement(ServiceTechnicianHomeScreen(), context);
                  finish(context);
                },
                child: Container(
                  width: width / 2.25,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: whiteF4F4,
                      border: Border.all(color: blue2C3F, width: 1)),
                  child: Center(
                    child: Text_Widget(
                      text: 'Clear',
                      fontSize: font14,
                      color: blue2C3F,
                      fontweight: wt600,
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  showCustomAlertDialog(context);
                  // callNextReplacement(ServiceTechnicianHomeScreen(selectedServiceCategory: "In Progress",), context);
                },
                child: Container(
                  width: width / 2.25,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50), color: blue2C3F),
                  child: Center(
                    child: Text_Widget(
                      text: 'Submit',
                      fontSize: font14,
                      color: whiteFFFF,
                      fontweight: wt600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

void showCustomAlertDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height; // Get screen height
  var width = MediaQuery.of(context).size.width; // Get screen width

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(
                  text: 'Please Confirm',
                  fontSize: font16,
                  fontweight: wt500,
                ),
                Text_Widget(
                  text: 'Confirm to update on Product Distribution records.',
                  fontSize: font12,
                  fontweight: wt400,
                ),
              ],
            ),
            sizedBoxHT25,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Cancel Button
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: height / 20,
                    width: width / 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: greyF4F4,
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Cancel",
                        fontSize: font14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                // Confirm Button
                InkWell(
                  onTap: () {
                    Navigator.pop(context); // Close the current dialog

                    // Navigate to VehicleStatusScreen after confirmation
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BottomNavigation(userId: '', userName: '', userPhone: '', region: '', regionId: '',),
                      ),
                    );
                  },
                  child: Container(
                    height: height / 20,
                    width: width / 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: blue3F9D,
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Confirm",
                        fontSize: font14,
                        fontweight: wt600,
                        color: whiteFFFF,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
