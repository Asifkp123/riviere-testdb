import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/modals/class.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../widgets/CustomBottleInputWidget.dart';

class ProductDistributionScreen extends StatelessWidget {
  const ProductDistributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sePro = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    bool keyboard= MediaQuery.of(context).viewInsets.bottom!=0;
    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: const Appbar_Widget(title: 'Product Distribution'),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Padding(
                padding: EdgeInsets.only(bottom: keyboard?220:0),
                child:Consumer<SalesExecutiveProvider>(
                    builder: (context2, salesExPro, child) {
                     return salesExPro.underSalesExecutivesList.isNotEmpty?
                     Column(
                      children: [
                        sizedBoxHT15,
          
                      Container(
                      width: width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: whiteFFFF,
                      ),
                      child: Consumer<SalesExecutiveProvider>(
                        builder: (context2, salesExPro, child) {
                          return PopupMenuButton<SalesExecutiveDetailModel>(
                            position: PopupMenuPosition.under,
                            color: Colors.white,
                            onSelected: (value1) {
                              salesExPro.setSelectedExecutive(value1);
                            },
                            itemBuilder: (context) => salesExPro.underSalesExecutivesList.map((executive) {
                              return PopupMenuItem<SalesExecutiveDetailModel>(
                                value: executive,
                                child: Text(executive.staffName), // Use actual property
                              );
                            }).toList(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    salesExPro.selectedExecutive?.staffName?? 'Select Executive',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: black0000,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Icon(Icons.arrow_drop_down, color: black0000),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
          
          
                      sizedBoxHT15,
                        Row(
                          children: [
                            const Icon(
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
                        Consumer<SalesExecutiveProvider>(
                            builder: (context1, value, child) {
                              return  CustomBottleInputWidget(
                                controller: value.providedFilledFiveGallonCt,
                                backgroundColor: whiteFFFF,
                                // bottleImagePath: 'assets/bottleFilled_Img.png',
                                bottleImagePath: 'assets/icons/package-received.png',
                                quantityBoxColor: greyF4F4,
                                bottleText: value.fiveGallonList.isNotEmpty
                                    ? value.fiveGallonList.first.productName
                                    : 'loading.....',
                              );
                            }
                        ),
                        sizedBoxHT10,
                        Consumer<SalesExecutiveProvider>(
                            builder: (context1, value, child) {
                              return CustomBottleInputWidget(
                                controller: value.providedEmptyFiveGallonCt,
                                backgroundColor: whiteFFFF,
                                bottleImagePath:'assets/icons/package-received.png',
                                quantityBoxColor: greyF4F4,
                                bottleText: value.emptyFiveGallonList.isNotEmpty
                                    ? value.emptyFiveGallonList.first.productName
                                    : 'Loading...',);
                            }
                        ),
                        sizedBoxHT20,
                        InkWell(
                          onTap: sePro.togglePrimaryDropdown,
                          child: Container(
                            padding: const EdgeInsets.only(bottom: 10),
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
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context1, value, child) {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: value.loadingList
                                        .where((item) => item.productCategory == "Pet Bottles")
                                        .toList().length,
                                    itemBuilder: (context, index) {
                                      List<LoadedClass> petBottlesLoadingList = value
                                          .loadingList
                                          .where((item) =>
                                      item.productCategory == "Pet Bottles")
                                          .toList();
                                      final item = petBottlesLoadingList[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: CustomBottleInputWidget(
                                          controller: item.controller,
                                          backgroundColor: Colors.white,
                                          quantityBoxColor: whiteF7F7,
                                          bottleText:item.productName,
                                          bottleImagePath: 'assets/icons/package-received.png',
                                              // 'assets/petBottles/petBottle.png',
                                        ),
                                      );
                                    },
                                  );
                                }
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
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context1, value, child) {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: value.loadingList
                                        .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                                        .toList().length,
                                    itemBuilder: (context, index) {
                                      final item =  value.loadingList
                                          .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                                          .toList()[index];
          
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: CustomBottleInputWidget(
                                          controller: item.controller,
                                          backgroundColor: Colors.white,
                                          quantityBoxColor: whiteF7F7,
                                          bottleText:item.productName,
                                          bottleImagePath:  'assets/icons/package-received.png',
                                        ),
                                      );
                                    },
                                  );
                                }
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
                            const Icon(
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
                        Consumer<SalesExecutiveProvider>(
                            builder: (context1, value, child) {
                              return  CustomBottleInputWidget(
                                controller: value.returnedFilledFiveGallonCt,
                                backgroundColor: whiteFFFF,
                                // bottleImagePath: 'assets/bottleFilled_Img.png',
                                bottleImagePath: 'assets/icons/package-received.png',
                                quantityBoxColor: greyF4F4,
                                bottleText: value.returnFiveGallonListForSe.isNotEmpty
                                    ? value.returnFiveGallonListForSe.first.productName
                                    : 'loading.....',
                              );
                            }
                        ),
                        sizedBoxHT10,
                        Consumer<SalesExecutiveProvider>(
                            builder: (context1, value, child) {
                              return CustomBottleInputWidget(
                                controller: value.returnedEmptyFiveGallonCt,
                                backgroundColor: whiteFFFF,
                                bottleImagePath:'assets/icons/package-received.png',
                                quantityBoxColor: greyF4F4,
                                bottleText: value.returnEmptyFiveGallonListForSe.isNotEmpty
                                    ? value.returnEmptyFiveGallonListForSe.first.productName
                                    : 'Loading...',);
                            }
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: sePro.toggleSecondaryDropdown,
                          child: Container(
                            padding: const EdgeInsets.only(bottom: 10),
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
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context1, value, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: value.returnPetBottlesListForSe
                                          .where((item) => item.productCategory == "Pet Bottles")
                                          .toList().length,
                                      itemBuilder: (context, index) {
                                        List<LoadedClass> petBottlesLoadingList = value
                                            .returnPetBottlesListForSe
                                            .where((item) =>
                                        item.productCategory == "Pet Bottles")
                                            .toList();
                                        final item = petBottlesLoadingList[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 10),
                                          child: CustomBottleInputWidget(
                                            controller: item.controller,
                                            backgroundColor: Colors.white,
                                            quantityBoxColor: whiteF7F7,
                                            bottleText:item.productName,
                                            bottleImagePath: 'assets/icons/package-received.png',
                                            // 'assets/petBottles/petBottle.png',
                                          ),
                                        );
                                      },
                                    );
                                  }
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
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context1, value, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: value.returnAccessoriesListForSe
                                          .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                                          .toList().length,
                                      itemBuilder: (context, index) {
                                        final item =  value.returnAccessoriesListForSe
                                            .where((item) => item.productCategory == "Accessories" || item.productCategory == "Others")
                                            .toList()[index];
          
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 10),
                                          child: CustomBottleInputWidget(
                                            controller: item.controller,
                                            backgroundColor: Colors.white,
                                            quantityBoxColor: whiteF7F7,
                                            bottleText:item.productName,
                                            bottleImagePath:  'assets/icons/package-received.png',
                                          ),
                                        );
                                      },
                                    );
                                  }
                              ),
                            ],
                          ),
                        sizedBoxHT65
                      ],
                    ):Padding(
                        padding: const EdgeInsets.only(top: 50),
                        child: Center(
                          child: Text_Widget(
                            text: "No sales executives were found.",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ),
                      );
                  }
                ),
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton:
        Consumer<SalesExecutiveProvider>(
            builder: (context2, salesExPro, child) {
            return salesExPro.underSalesExecutivesList.isNotEmpty?
              Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 41,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Consumer<SalesExecutiveProvider>(
                      builder: (context23,saleExPro,child) {
                      return InkWell(
                        onTap: () {
                         saleExPro.clearDistributionControllers();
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
                      );
                    }
                  ),
                  Consumer<SalesExecutiveProvider>(
                    builder: (context23,saleExPro,child) {
                      return InkWell(
                        onTap: () {
                          if(saleExPro.selectedExecutive!=null){
                            if (saleExPro.isAnyItemSelected()) {

                              showCustomAlertDialog(context);
                            }
                            else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.red,
                                    content: Text("Please enter at least one item quantity greater than 0.")),
                              );
                            }
                          }else{
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text("Please select executive")),
                            );
                          }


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
                      );
                    }
                  ),
                ],
              ),
            ):SizedBox();
          }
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
                Consumer<SalesExecutiveProvider>(
                  builder: (context32,salesExPro,child) {
                    return InkWell(
                      onTap: () {
                        salesExPro.addProductDistribution();
                        Navigator.pop(context); // Close the current dialog
                        Navigator.pop(context); // Close the current dialog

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
                    );
                  }
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
