import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ShowAddOtherProductDialoge extends StatelessWidget {
  const ShowAddOtherProductDialoge({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<Createphoneorderscreencontroller>(context, listen: false);

    List<String> productimage = [
      'assets/hot&Cool Dispenser.png',
      "assets/images/bottle rak.png",
      "assets/miniwaterdispenser.png",
      "assets/manual pump.png",
      "assets/Tissue.png"
    ];
    List<String> petbottleimage = [
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
    ];
    List<String> bottlename = [
      "220 ml x 1 Carton",
      "330 ml x 24 Pcs",
      "500 ml x 24 Pcs",
      "1.5 Ltr x 12 Pcs",
    ];
    List<String> bottleAmount = ["10", "10", "10", "10"];
    List<String> productAmount = ["350", "20", "30", "15", "9"];
    List<String> productename = [
      "Hot & Cool Dispenser",
      "Bottle Rak",
      "Mini Water Dispenser",
      "Manual Pump",
      "Tissue 1*5 150 double ply"
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Consumer<Createphoneorderscreencontroller>(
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
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: bottlename.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      bool isSelected =
                          saleValue.selectedBottles.contains(index);
                      return InkWell(
                        onTap: () {
                          if (isSelected) {
                            saleValue.removeSelectedBottle(index);
                          } else {
                            saleValue.addSelectedBottle(index);
                          }
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: isSelected ? blueF3FF : whiteFFFF,
                              border: isSelected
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
                                    child: Image.asset(petbottleimage[index])),
                                Text_Widget(
                                  text: bottlename[index],
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '${bottleAmount[index]} AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      );
                    }),
                Consumer<Createphoneorderscreencontroller>(
                    builder: (context, saleValue, child) {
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
                                print("220 ml x 1 Carton");
                              } else if (saleValue.selectedBottles
                                  .contains(1)) {
                                homeProvider.select300ml();
                                print("330 ml x 24 Pcs");
                              } else if (saleValue.selectedBottles
                                  .contains(2)) {
                                homeProvider.select500ml();
                              } else if (saleValue.selectedBottles
                                  .contains(3)) {
                                homeProvider.select1L();
                              }
                              saleValue.clearSelections();
                              Navigator.pop(context);
                            }
                          : () {}, // Disable button if nothing is selected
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

class ShowAddOtherProductDialogeForAddAccessories extends StatelessWidget {
  const ShowAddOtherProductDialogeForAddAccessories({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<Createphoneorderscreencontroller>(context, listen: false);

    List<String> productimage = [
      'assets/hot&Cool Dispenser.png',
      "assets/images/bottle rak.png",
      "assets/miniwaterdispenser.png",
      "assets/manual pump.png",
      "assets/Tissue.png"
    ];
    List<String> petbottleimage = [
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
      'assets/petBottles/220ml.png',
    ];
    List<String> bottlename = [
      "220 ml x 1 Carton",
      "330 ml x 24 Pcs",
      "500 ml x 24 Pcs",
      "1.5 Ltr x 12 Pcs",
    ];
    List<String> bottleAmount = ["10", "10", "10", "10"];
    List<String> productAmount = ["350", "20", "30", "15", "9"];
    List<String> productename = [
      "Hot & Cool Dispenser",
      "Bottle Rak",
      "Mini Water Dispenser",
      "Manual Pump",
      "Tissue 1*5 150 double ply"
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Consumer<Createphoneorderscreencontroller>(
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
                // Pet Bottles Section
                // Padding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                //   child: Align(
                //     alignment: Alignment.centerLeft,
                //     child: Text_Widget(
                //       text: 'Pet Bottles',
                //       fontSize: font12,
                //       color: grey5454,
                //     ),
                //   ),
                // ),
                // ListView.builder(
                //     physics: NeverScrollableScrollPhysics(),
                //     itemCount: bottlename.length,
                //     shrinkWrap: true,
                //     itemBuilder: (BuildContext context, int index) {
                //       bool isSelected =
                //           saleValue.selectedBottles.contains(index);
                //       return InkWell(
                //         onTap: () {
                //           if (isSelected) {
                //             saleValue.removeSelectedBottle(index);
                //           } else {
                //             saleValue.addSelectedBottle(index);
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
                //                     child: Image.asset(petbottleimage[index])),
                //                 Text_Widget(
                //                   text: bottlename[index],
                //                   fontSize: font12,
                //                 ),
                //                 Spacer(),
                //                 Text_Widget(
                //                   text: '${bottleAmount[index]} AED',
                //                   fontSize: font12,
                //                 )
                //               ],
                //             )),
                //       );
                //     }),
                // Consumer<Createphoneorderscreencontroller>(
                //     builder: (context, saleValue, child) {
                //   return Padding(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 16.0, vertical: 10),
                //     child: PrimaryButton_Widget(
                //       width: double.maxFinite,
                //       text: "Continue",
                //       onPressed: (saleValue.selectedBottles.isNotEmpty ||
                //               saleValue.selectedAccessories.isNotEmpty)
                //           ? () {
                //               if (saleValue.selectedBottles.contains(0)) {
                //                 homeProvider.select200ml();
                //                 print("220 ml x 1 Carton");
                //               } else if (saleValue.selectedBottles
                //                   .contains(1)) {
                //                 homeProvider.select300ml();
                //                 print("330 ml x 24 Pcs");
                //               } else if (saleValue.selectedBottles
                //                   .contains(2)) {
                //                 homeProvider.select500ml();
                //               } else if (saleValue.selectedBottles
                //                   .contains(3)) {
                //                 homeProvider.select1L();
                //               }
                //               saleValue.clearSelections();
                //               Navigator.pop(context);
                //             }
                //           : () {}, // Disable button if nothing is selected
                //     ),
                //   );
                // }),
                //Accessories Section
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
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: productename.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      bool isSelected =
                          saleValue.selectedAccessories.contains(index);
                      return InkWell(
                        onTap: () {
                          if (isSelected) {
                            saleValue.removeSelectedAccessory(index);
                          } else {
                            saleValue.addSelectedAccessory(index);
                          }
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: isSelected ? blueF3FF : whiteFFFF,
                              border: isSelected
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
                                    child: Image.asset(productimage[index])),
                                Text_Widget(
                                  text: productename[index],
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '${productAmount[index]} AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      );
                    }),
                Consumer<Createphoneorderscreencontroller>(
                    builder: (context, saleValue, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 10),
                    child: PrimaryButton_Widget(
                      width: double.maxFinite,
                      text: "Continue",
                      onPressed: (saleValue.selectedAccessories.isNotEmpty)
                          ? () {
                              if (saleValue.selectedAccessories.contains(0)) {
                                homeProvider.selectHotCoolDispenser();
                                print("Clicked Hot & Cool Dispenser");
                              } else if (saleValue.selectedAccessories
                                  .contains(1)) {
                                homeProvider.selectBottleRak();
                                print("ClickedBottle Rak");
                              } else if (saleValue.selectedAccessories
                                  .contains(2)) {
                                homeProvider.selectMiniWaterDispenser();
                              } else if (saleValue.selectedAccessories
                                  .contains(3)) {
                                homeProvider.selectManualPamp();
                              } else if (saleValue.selectedAccessories
                                  .contains(4)) {
                                homeProvider.selectTissueDoublePly();
                              }
                              saleValue.clearSelections();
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
