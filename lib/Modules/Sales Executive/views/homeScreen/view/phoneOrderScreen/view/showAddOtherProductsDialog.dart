import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ShowAddOtherProductDialoge extends StatelessWidget {
  const ShowAddOtherProductDialoge({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<CreatephoneorderscreenProvider>(context, listen: false);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: whiteF7F7,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              sizedBoxHT8,
              // Pet Bottles Section
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'Products',
                    fontSize: font12,
                    color: grey5454,
                  ),
                ),
              ),
              Consumer<SalesManProvider>(
                  builder: (context3,salesmanPro,child) {
                    return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: salesmanPro.petBottlesWithTissueList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context59, int index) {
                          var item =salesmanPro.petBottlesWithTissueList[index];
                          return InkWell(
                            onTap: () {
                              if(item.isSelected){
                                salesmanPro.unselectPetBottlesAndTissue(item.productName);
                              }else{
                                salesmanPro.selectPetBottlesAndTissue(item.productName);
                              }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 5),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color:  salesmanPro.petBottlesWithTissueList[index].isSelected ? blueF3FF : whiteFFFF,
                                  border:  salesmanPro.petBottlesWithTissueList[index].isSelected
                                      ? Border.all(color: blue3F9D, width: 1)
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                        height: height / 19,
                                        width: width / 8,
                                        margin: const EdgeInsets.only(right: 10),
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
                                        child: Image.network( salesmanPro.petBottlesWithTissueList[index].productImage)),
                                    Text_Widget(
                                      text:  salesmanPro.petBottlesWithTissueList[index].productName,
                                      fontSize: font12,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${salesmanPro.petBottlesWithTissueList[index].price} AED',
                                      fontSize: font12,
                                    )
                                  ],
                                )),
                          );
                        });
                  }
              ),

              Consumer2<CreatephoneorderscreenProvider,SalesManProvider>(
                  builder: (context56, saleValue, salesmanPro,child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 10),
                  child: PrimaryButton_Widget(
                    width: double.maxFinite,
                    text: "Continue",
                    onPressed: (saleValue.selectedBottles.isNotEmpty)
                        ? () {
                            if (saleValue.selectedBottles.contains(0)) {
                              homeProvider.select200ml();
                            }
                            if (saleValue.selectedBottles.contains(1)) {
                              homeProvider.select300ml();
                            }
                            if (saleValue.selectedBottles.contains(2)) {
                              homeProvider.select500ml();
                            }
                            if (saleValue.selectedBottles.contains(3)) {
                              homeProvider.select1L();
                            }
                            saleValue.clearSelections();
                            Navigator.pop(context);
                          }
                        : () {},

                    // Disable button if nothing is selected
                  ),
                );
              }),

              // Accessories Section
              // Padding(
              //   padding: const EdgeInsets.symmetric(
              //       horizontal: 16, vertical: 10),
              //   child: Align(
              //     alignment: Alignment.centerLeft,
              //     child: Text_Widget(
              //       text: 'Accessories',
              //       fontSize: font12,
              //       color: grey5454,
              //     ),
              //   ),
              // ),
              // ListView.builder(
              //     physics: NeverScrollableScrollPhysics(),
              //     itemCount: productename.length,
              //     shrinkWrap: true,
              //     itemBuilder: (BuildContext context, int index) {
              //       bool isSelected =
              //           saleValue.selectedAccessories.contains(index);
              //       return InkWell(
              //         onTap: () {
              //           if (isSelected) {
              //             saleValue.removeSelectedAccessory(index);
              //           } else {
              //             if (productename[index] == "Hot & Cool Dispenser") {
              //               homeProvider.selectHotCoolDispenser();
              //               print("Clicked Hot & Cool Dispenser");
              //             } else if (productename[index] == "Bottle Rak") {
              //               homeProvider.selectBottleRak();
              //               print("ClickedBottle Rak");
              //             } else if (productename[index] ==
              //                 "Mini Water Dispenser") {
              //               homeProvider.selectMiniWaterDispenser();
              //             } else if (productename[index] == "Manual Pump") {
              //               homeProvider.selectManualPamp();
              //             } else if (productename[index] ==
              //                 "Tissue 1*5 150 double ply") {
              //               homeProvider.selectTissueDoublePly();
              //             }
              //             saleValue.addSelectedAccessory(index);
              //           }
              //         },
              //         child: Container(
              //             padding: const EdgeInsets.symmetric(
              //                 vertical: 10, horizontal: 10),
              //             margin: EdgeInsets.symmetric(
              //                 horizontal: 16, vertical: 5),
              //             width: width / 1.1,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(15),
              //               color: isSelected ? blueF3FF : whiteFFFF,
              //               border: isSelected
              //                   ? Border.all(color: blue3F9D, width: 1)
              //                   : null,
              //             ),
              //             child: Row(
              //               children: [
              //                 Container(
              //                     height: height / 19,
              //                     width: width / 8,
              //                     margin: EdgeInsets.only(right: 10),
              //                     padding: EdgeInsets.all(6),
              //                     decoration: BoxDecoration(
              //                       borderRadius: BorderRadius.circular(10),
              //                       boxShadow: const [
              //                         BoxShadow(
              //                           color: grey0D0D,
              //                           blurRadius: 1,
              //                           spreadRadius: 1,
              //                         ),
              //                       ],
              //                       color: whiteFFFF,
              //                     ),
              //                     child: Image.asset(productimage[index])),
              //                 Text_Widget(
              //                   text: productename[index],
              //                   fontSize: font12,
              //                 ),
              //                 Spacer(),
              //                 Text_Widget(
              //                   text: '${productAmount[index]} AED',
              //                   fontSize: font12,
              //                 )
              //               ],
              //             )),
              //       );
              //     }),
            ],
          ),
        ),
        Positioned(
            top: 0,
            right: 0,
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.close)))
      ],
    );
  }
}

class ShowAddOtherProductDialogeForAddAccessories extends StatelessWidget {
  const ShowAddOtherProductDialogeForAddAccessories({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Consumer<CreatephoneorderscreenProvider>(
            builder: (context, saleValue, child) {
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT8,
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
                  builder: (context33,salesExPro,child) {
                    return ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: salesExPro.accessoriesList.where((e) => e.productName != "Riviere Tissue").length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context25, int index) {
                          var item =salesExPro.accessoriesList.where((e) => e.productName != "Riviere Tissue").toSet().toList()[index];
                          return InkWell(
                            onTap: () {
                              if(item.isSelected){
                                salesExPro.unselectAccessories(item.productName);
                              }else{
                                salesExPro.selectAccessories(item.productName);
                              }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 5),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: item.isSelected ? blueF3FF : whiteFFFF,
                                  border: item.isSelected
                                      ? Border.all(color: blue3F9D, width: 1)
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                        height: height / 19,
                                        width: width / 8,
                                        margin: const EdgeInsets.only(right: 10),
                                        padding: const EdgeInsets.all(6),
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
                                        child: Image.network(item.productImage)),
                                    Text_Widget(
                                      text: item.productName,
                                      fontSize: font12,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${item.price} AED',
                                      fontSize: font12,
                                    )
                                  ],
                                )),
                          );
                        });
                  }
                ),
                Consumer<SalesExecutiveProvider>(
                    builder: (context33, salesExPro, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 10),
                    child: PrimaryButton_Widget(
                      width: double.maxFinite,
                      text: "Continue",
                      onPressed: (salesExPro.accessoriesList.any((e)=>e.isSelected))
                          ? () {
                              // saleValue.clearSelections();
                              Navigator.pop(context);
                            }
                          : () {}, // Disable button if nothing is selected
                    ),
                  );
                }),
              ],
            ),
          );
        }),
        Positioned(
            top: 0,
            right: 0,
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.close)))
      ],
    );
  }
}
