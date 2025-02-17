import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Models/productModel.dart';

///new screen
class AddProductScreen_AddEnquirySE extends StatelessWidget {
  const AddProductScreen_AddEnquirySE({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);

   

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Add Product',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        //height: 50,
      ),
      bottomNavigationBar: Consumer<SalesExecutiveProvider>(
          builder: (context, saleValue, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: PrimaryButton_Widget(
            width: double.maxFinite,
            text: "Continue",
            onPressed: (saleValue.selectedBottles.isNotEmpty ||
                    saleValue.selectedAccessories.isNotEmpty)
                ? () {
                    saleValue.clearSelections();
                    Navigator.pop(context);
                  }
                : () {}, // Disable button if nothing is selected
          ),
        );
      }),
      body: Consumer<SalesExecutiveProvider>(
          builder: (context, saleValue, child) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: whiteF7F7,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Pet Bottles Section
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: 'Pet Bottles',
                      fontSize: font12,
                      color: grey5454,
                    ),
                  ),
                ),

                Consumer<SalesExecutiveProvider>(
                  builder: (context3,provider,child) {
                    return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.petBottleList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context59, int index) {
                          // bool isSelected = saleValue.selectedBottles.contains(index);
                          return InkWell(
                            onTap: () {
                              // if (isSelected) {
                              //   saleValue.removeSelectedBottle(index);
                              // } else {
                              //   if (bottleName[index] == "220 ml x 1 Carton") {
                              //     homeProvider.select200ml();
                              //     print("220 ml x 1 Carton");
                              //   } else if (bottleName[index] == "330 ml x 24 Pcs") {
                              //     homeProvider.select300ml();
                              //     print("330 ml x 24 Pcs");
                              //   } else if (bottleName[index] == "500 ml x 24 Pcs") {
                              //     homeProvider.select500ml();
                              //   } else if (bottleName[index] ==
                              //       "1.5 Ltr x 12 Pcs") {
                              //     homeProvider.select1L();
                              //   }
                              //   saleValue.addSelectedBottle(index);
                              // }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 5),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color:  provider.petBottleList[index].isSelected ? blueF3FF : whiteFFFF,
                                  border:  provider.petBottleList[index].isSelected
                                      ? Border.all(color: blue3F9D, width: 1)
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                        height: height / 19,
                                        width: width / 8,
                                        margin: EdgeInsets.only(right: 10),
                                        padding: EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: grey0D0D,
                                              blurRadius: 1,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                          color: whiteFFFF,
                                        ),
                                        child: Image.asset( provider.petBottleList[index].productImage)),
                                    Text_Widget(
                                      text:  provider.petBottleList[index].productName,
                                      fontSize: font12,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${ provider.petBottleList[index].price} AED',
                                      fontSize: font12,
                                    )
                                  ],
                                )),
                          );
                        });
                  }
                ),

                // Accessories Section
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: 'Accessories',
                      fontSize: font12,
                      color: grey5454,
                    ),
                  ),
                ),
                Consumer<SalesExecutiveProvider>(
                    builder: (context38,provider,child) {
                    return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.accessoriesList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context12, int index) {
                          // bool isSelected = saleValue.selectedAccessories.contains(index);
                          return InkWell(
                            onTap: () {
                              // if (isSelected) {
                              //   saleValue.removeSelectedAccessory(index);
                              // }
                              // else {
                              //   if (productename[index] == "Hot & Cool Dispenser") {
                              //     homeProvider.selectHotCoolDispenser();
                              //     print("Clicked Hot & Cool Dispenser");
                              //   } else if (productename[index] == "Bottle Rak") {
                              //     homeProvider.selectBottleRak();
                              //     print("ClickedBottle Rak");
                              //   } else if (productename[index] ==
                              //       "Mini Water Dispenser") {
                              //     homeProvider.selectMiniWaterDispenser();
                              //   } else if (productename[index] == "Manual Pump") {
                              //     homeProvider.selectManualPamp();
                              //   } else if (productename[index] ==
                              //       "Tissue 1*5 150 double ply") {
                              //     homeProvider.selectTissueDoublePly();
                              //   }
                              //   saleValue.addSelectedAccessory(index);
                              // }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color:  provider.accessoriesList[index].isSelected ? blueF3FF : whiteFFFF,
                                  border: provider.accessoriesList[index].isSelected
                                      ? Border.all(color: blue3F9D, width: 1)
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                        height: height / 19,
                                        width: width / 8,
                                        margin: EdgeInsets.only(right: 10),
                                        padding: EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: grey0D0D,
                                              blurRadius: 1,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                          color: whiteFFFF,
                                        ),
                                        child: Image.asset( provider.accessoriesList[index].productImage)),
                                    Text_Widget(
                                      text:  provider.accessoriesList[index].productName,
                                      fontSize: font12,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${ provider.accessoriesList[index].price} AED',
                                      fontSize: font12,
                                    )
                                  ],
                                )),
                          );
                        });
                  }
                ),

                SizedBox(
                  height: 35,
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
