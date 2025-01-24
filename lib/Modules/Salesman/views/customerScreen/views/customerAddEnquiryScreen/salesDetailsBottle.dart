import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// class SalesDetailsBottle extends StatelessWidget {
//   const SalesDetailsBottle({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<SalesmenHomescreenController>(context, listen: false);
//
//     List<String> productimage = [
//       'assets/hot&Cool Dispenser.png',
//       "assets/images/bottle rak.png",
//       "assets/miniwaterdispenser.png",
//       "assets/manual pump.png",
//       "assets/Tissue.png"
//     ];
//     List<String> petbottleimage = [
//       'assets/petBottles/b330ml.png',
//       'assets/petBottles/b330ml.png',
//       "assets/petBottles/b500ml.png",
//       "assets/petBottles/b1.5l.png"
//     ];
//     List<String> bottlename = [
//       "200 ml x 1 Carton",
//       '300 ml x 24 Pcs',
//       "500 ml x 24 Pcs",
//       "1.5 Ltr x 12 Pcs",
//     ];
//     List<String> bottleAmount = ["10", "10", "10", "10"];
//     List<String> productAmount = ["350", "20", "30", "15", "9"];
//     List<String> productename = [
//       "Hot & Cool Dispenser",
//       "Bottle Rak",
//       "Mini Water Dispenser",
//       "Manual Pump",
//       "Tissue 1*5 150 double ply"
//     ];
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: 'Add Product',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//         height: height / 12.7,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: Consumer<SalesmenHomescreenController>(
//           builder: (context, saleValue, child) {
//             return PrimaryButton_Widget(
//               text: "Continue",
//               onPressed: (saleValue.selectedBottles.isNotEmpty || saleValue.selectedAccessories.isNotEmpty)
//                   ? () {
//                 // Navigate to the next screen with selected items
//                 Navigator.pop(context);
//                 // callNext(SalesDetailsScreen_salesman(), context);
//               }
//                   : (){}, // Disable button if nothing is selected
//             );
//           }
//       ),
//       body: Consumer<SalesmenHomescreenController>(
//           builder: (context, saleValue, child) {
//             return Container(
//               width: 500,
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
//               decoration: BoxDecoration(
//                 color: whiteF7F7,
//                 borderRadius: BorderRadius.circular(20.0),
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // Pet Bottles Section
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text_Widget(
//                           text: 'Pet Bottles',
//                           fontSize: font12,
//                           color: grey5454,
//                         ),
//                       ),
//                     ),
//                     ListView.builder(
//                         physics: NeverScrollableScrollPhysics(),
//                         itemCount: bottlename.length,
//                         shrinkWrap: true,
//                         itemBuilder: (BuildContext context, int index) {
//                           final petbottle=bottlename[index];
//                           bool isSelected = saleValue.selectedBottles.contains(bottlename);
//                           return InkWell(
//                             onTap: () {
//                               if (isSelected==true) {
//                                 saleValue.addBottle(petbottle);
//                               } else {
//                                 saleValue.removeBottle(petbottle);
//                               }
//                             },
//                             child: Container(
//                                 padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                                 margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                                 width: width / 1.1,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(15),
//                                   color: isSelected ? blueF3FF : whiteFFFF,
//                                   border: isSelected
//                                       ? Border.all(color: blue3F9D, width: 1)
//                                       : null,
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                         height: height / 19,
//                                         width: width / 8,
//                                         margin: EdgeInsets.only(right: 10),
//                                         padding: EdgeInsets.all(6),
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(10),
//                                           boxShadow: const [
//                                             BoxShadow(
//                                               color: grey0D0D,
//                                               blurRadius: 1,
//                                               spreadRadius: 1,
//                                             ),
//                                           ],
//                                           color: whiteFFFF,
//                                         ),
//                                         child: Image.asset(petbottleimage[index])
//                                     ),
//                                     Text_Widget(
//                                       text: bottlename[index],
//                                       fontSize: font12,
//                                     ),
//                                     Spacer(),
//                                     Text_Widget(
//                                       text: '${bottleAmount[index]} AED',
//                                       fontSize: font12,
//                                     )
//                                   ],
//                                 )
//                             ),
//                           );
//                         }
//                     ),
//
//                     // Accessories Section
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text_Widget(
//                           text: 'Accessories',
//                           fontSize: font12,
//                           color: grey5454,
//                         ),
//                       ),
//                     ),
//                     ListView.builder(
//                         physics: NeverScrollableScrollPhysics(),
//                         itemCount: productename.length,
//                         shrinkWrap: true,
//                         itemBuilder: (BuildContext context, int index) {
//                           final accessories=bottlename[index];
//                           bool isSelected = saleValue.selectedAccessories.contains(accessories);
//                           return InkWell(
//                             onTap: () {
//                               if (isSelected) {
//                                 saleValue.addAccessories(accessories);
//                               } else {
//                                 saleValue.removeAccessories(accessories);
//                               }
//                             },
//                             child: Container(
//                                 padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                                 margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                                 width: width / 1.1,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(15),
//                                   color: isSelected ? blueF3FF : whiteFFFF,
//                                   border: isSelected
//                                       ? Border.all(color: blue3F9D, width: 1)
//                                       : null,
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                         height: height / 19,
//                                         width: width / 8,
//                                         margin: EdgeInsets.only(right: 10),
//                                         padding: EdgeInsets.all(6),
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(10),
//                                           boxShadow: const [
//                                             BoxShadow(
//                                               color: grey0D0D,
//                                               blurRadius: 1,
//                                               spreadRadius: 1,
//                                             ),
//                                           ],
//                                           color: whiteFFFF,
//                                         ),
//                                         child: Image.asset(productimage[index])
//                                     ),
//                                     Text_Widget(
//                                       text: productename[index],
//                                       fontSize: font12,
//                                     ),
//                                     Spacer(),
//                                     Text_Widget(
//                                       text: '${productAmount[index]} AED',
//                                       fontSize: font12,
//                                     )
//                                   ],
//                                 )
//                             ),
//                           );
//                         }
//                     ),
//
//                     SizedBox(height: 35,)
//                   ],
//                 ),
//               ),
//             );
//           }
//       ),
//     );
//   }
// }
///new screen using gpt
class SalesDetailsBottle extends StatelessWidget {
  const SalesDetailsBottle({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenController>(context, listen: false);

    List<String> productimage = [
      'assets/hot&Cool Dispenser.png',
      "assets/images/bottle rak.png",
      "assets/miniwaterdispenser.png",
      "assets/manual pump.png",
      "assets/Tissue.png"
    ];
    List<String> petbottleimage = [
      'assets/petBottles/b330ml.png',
      'assets/petBottles/b330ml.png',
      "assets/petBottles/b500ml.png",
      "assets/petBottles/b1.5l.png"
    ];
    List<String> bottlename = [
      "200 ml x 1 Carton",
      '300 ml x 24 Pcs',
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

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Add Product',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Consumer<SalesmenHomescreenController>(
            builder: (context, saleValue, child) {
              return PrimaryButton_Widget(
                text: "Continue",
                onPressed: (saleValue.selectedBottles.isNotEmpty || saleValue.selectedAccessories.isNotEmpty)
                    ? () {
                  // Navigate to the next screen with selected items
                  Navigator.pop(context);

                }
                    : (){}, // Disable button if nothing is selected
              );
            }
        ),
      body: Consumer<SalesmenHomescreenController>(
          builder: (context, saleValue, child) {
            return Container(
              width: 500,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              decoration: BoxDecoration(
                color: whiteF7F7,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Pet Bottles Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                          bool isSelected = saleValue.selectedBottles.contains(index);
                          return InkWell(
                            onTap: () {
                              if (isSelected) {
                                saleValue.removeSelectedBottle(index);
                              } else {
                                saleValue.addSelectedBottle(index);
                              }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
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
                                        child: Image.asset(petbottleimage[index])
                                    ),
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
                                )
                            ),
                          );
                        }
                    ),

                    // Accessories Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                          bool isSelected = saleValue.selectedAccessories.contains(index);
                          return InkWell(
                            onTap: () {
                              if (isSelected) {
                                saleValue.removeSelectedAccessory(index);
                              } else {
                                saleValue.addSelectedAccessory(index);
                              }
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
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
                                        child: Image.asset(productimage[index])
                                    ),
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
                                )
                            ),
                          );
                        }
                    ),

                    SizedBox(height: 35,)
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}
///old code with updation
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
// import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
//
// class SalesDetailsBottle extends StatelessWidget {
//   const SalesDetailsBottle({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<SalesmenHomescreenController>(context, listen: false);
//
//     List<String> productimage = [
//       'assets/hot&Cool Dispenser.png',
//       "assets/images/bottle rak.png",
//       "assets/miniwaterdispenser.png",
//       "assets/manual pump.png",
//       "assets/Tissue.png"
//     ];
//     List<String> petbottleimage = [
//       'assets/petBottles/b330ml.png'
//       'assets/petBottles/b330ml.png',
//       "assets/petBottles/b500ml.png",
//       "assets/petBottles/b1.5l.png"
//     ];
//     List<String> bottlename = [
//       "200 ml x 1 Carton"
//       '300 ml x 24 Pcs',
//       "500 ml x 24 Pcs",
//       "1.5 Ltr x 12 Pcs",
//     ];
//     List<String>bottleAmount=["10","10","10","10"];
//     List<String> productAmount = ["350", "20", "30", "15", "9"];
//     List<String> productename = [
//       "Hot & Cool Dispenser",
//       "Bottle Rak",
//       "Mini Water Dispenser",
//       "Manual Pump",
//       "Tissue 1*5 150 double ply"
//     ];
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: 'Add Product',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//         height: height / 12.7,
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: PrimaryButton_Widget(text: "Continue", onPressed: () {
//
//       },),
//       body: Consumer<SalesmenHomescreenController>(
//         builder: (context,saleValue,child) {
//           return Container(
//             width: 500,
//             padding:
//             const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
//             decoration: BoxDecoration(
//               color: whiteF7F7,
//               borderRadius: BorderRadius.circular(20.0),
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 10),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text_Widget(
//                         text: 'Pet Bottles',
//                         fontSize: font12,
//                         color: grey5454,
//                       ),
//                     ),
//                   ),
//                   ListView.builder(
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: bottlename.length,
//                       shrinkWrap: true,
//                       itemBuilder: (BuildContext context, int index) {
//                         // var isSelected=saleValue.selectedAccessories.contains(index);
//                         return InkWell(
//                           onTap: () {
//                             // Navigator.push(
//                             //     context,
//                             //     MaterialPageRoute(
//                             //       builder: (context) =>
//                             //           ServiceAgreementSubscreen(),
//                             //     ));
//                             if (bottlename[index] == "200 ml x 1 Carton") {
//                               homeProvider.select200ml();
//                               Navigator.pop(context);
//                               print("200 ml x 1 Carton");
//                             } else if (bottlename[index] == "330 ml x 24 Pcs") {
//                               homeProvider.select300ml();
//                               Navigator.pop(context);
//                               print("Clicked 330 ml x 24 Pcs");
//                             } else if (bottlename[index] == "500 ml x 24 Pcs") {
//                               homeProvider.select500ml();
//                               Navigator.pop(context);
//                             } else if (bottlename[index] == "1.5 Ltr x 12 Pcs") {
//                               homeProvider.select1L();
//                               Navigator.pop(context);
//                             }
//                           },
//                           child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 10, horizontal: 10),
//                               margin: EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 5),
//                               width: width / 1.1,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(15),
//                                 color: whiteFFFF,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                       height: height / 19,
//                                       width: width / 8,
//                                       margin: EdgeInsets.only(right: 10),
//                                       padding: EdgeInsets.all(6),
//                                       decoration: BoxDecoration(
//                                         borderRadius:
//                                         BorderRadius.circular(10),
//                                         boxShadow: const [
//                                           BoxShadow(
//                                             color: grey0D0D,
//                                             blurRadius: 1,
//                                             spreadRadius: 1,
//                                           ),
//                                         ],
//                                         color: whiteFFFF,
//                                       ),
//                                       child:
//                                       Image.asset(petbottleimage[index])),
//                                   Text_Widget(
//                                     text: bottlename[index],
//                                     fontSize: font12,
//                                   ),
//                                   Spacer(),
//                                   Text_Widget(
//                                     text: '${bottleAmount[index]} AED',
//                                     fontSize: font12,
//                                   )
//                                 ],
//                               )),
//                         );
//                       }),
//                   InkWell(
//                     onTap: () {
//                       homeProvider.select200ml();
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: EdgeInsets.only(right: 10),
//                                 padding: EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(
//                                     'assets/petBottles/b330ml.png')),
//                             Text_Widget(
//                               text: '220 ml x 1 Carton',
//                               fontSize: font12,
//                             ),
//                             Spacer(),
//                             Text_Widget(
//                               text: '10 AED',
//                               fontSize: font12,
//                             )
//                           ],
//                         )),
//                   ),
//                   InkWell(
//                     onTap: () {
//                       homeProvider.select300ml();
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: EdgeInsets.only(right: 10),
//                                 padding: EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(
//                                     'assets/petBottles/b330ml.png')),
//                             Text_Widget(
//                               text: '330 ml x 24 Pcs',
//                               fontSize: font12,
//                             ),
//                             Spacer(),
//                             Text_Widget(
//                               text: '10 AED',
//                               fontSize: font12,
//                             )
//                           ],
//                         )),
//                   ),
//
//                   InkWell(
//                     onTap: () {
//                       homeProvider.select500ml();
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: EdgeInsets.only(right: 10),
//                                 padding: EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(
//                                     "assets/petBottles/b500ml.png")),
//                             Text_Widget(
//                               text: '500 ml x 24 Pcs',
//                               fontSize: font12,
//                             ),
//                             Spacer(),
//                             Text_Widget(
//                               text: '10 AED',
//                               fontSize: font12,
//                             )
//                           ],
//                         )),
//                   ),
//                   InkWell(
//                     onTap: () {
//                       homeProvider.select1L();
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 10, horizontal: 10),
//                         margin: EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                                 height: height / 19,
//                                 width: width / 8,
//                                 margin: EdgeInsets.only(right: 10),
//                                 padding: EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: grey0D0D,
//                                       blurRadius: 1,
//                                       spreadRadius: 1,
//                                     ),
//                                   ],
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Image.asset(
//                                     "assets/petBottles/b1.5l.png")),
//                             Text_Widget(
//                               text: '1.5 Ltr x 12 Pcs',
//                               fontSize: font12,
//                             ),
//                             Spacer(),
//                             Text_Widget(
//                               text: '10 AED',
//                               fontSize: font12,
//                             )
//                           ],
//                         )),
//                   ),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 10),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text_Widget(
//                         text: 'Accessories',
//                         fontSize: font12,
//                         color: grey5454,
//                       ),
//                     ),
//                   ),
//                   ListView.builder(
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: productename.length,
//                       shrinkWrap: true,
//                       itemBuilder: (BuildContext context, int index) {
//                         var isSelected=saleValue.selectedAccessories.contains(index);
//                         return InkWell(
//                           onTap: () {
//                             // Navigator.push(
//                             //     context,
//                             //     MaterialPageRoute(
//                             //       builder: (context) =>
//                             //           ServiceAgreementSubscreen(),
//                             //     ));
//                             if (productename[index] == "Hot & Cool Dispenser") {
//                           homeProvider.selectHotCoolDispenser();
//                           Navigator.pop(context);
//                           print("Clicked Hot & Cool Dispenser");
//                         } else if (productename[index] == "Bottle Rak") {
//                           homeProvider.selectBottleRak();
//                           Navigator.pop(context);
//                           print("ClickedBottle Rak");
//                         } else if (productename[index] == "Mini Water Dispenser") {
//                           homeProvider.selectMiniWaterDispenser();
//                           Navigator.pop(context);
//                         } else if (productename[index] == "Manual Pump") {
//                           homeProvider.selectManualPamp();
//                           Navigator.pop(context);
//                         } else if (productename[index] == "Tissue 1*5 150 double ply") {
//                           homeProvider.selectTissueDoublePly();
//                           Navigator.pop(context);
//                         }
//                           },
//                           child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 10, horizontal: 10),
//                               margin: EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 5),
//                               width: width / 1.1,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(15),
//                                 color: whiteFFFF,
//                               ),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                       height: height / 19,
//                                       width: width / 8,
//                                       margin: EdgeInsets.only(right: 10),
//                                       padding: EdgeInsets.all(6),
//                                       decoration: BoxDecoration(
//                                         borderRadius:
//                                         BorderRadius.circular(10),
//                                         boxShadow: const [
//                                           BoxShadow(
//                                             color: grey0D0D,
//                                             blurRadius: 1,
//                                             spreadRadius: 1,
//                                           ),
//                                         ],
//                                         color: isSelected?blue3F9D:whiteFFFF,
//                                       ),
//                                       child:
//                                       Image.asset(productimage[index])),
//                                   Text_Widget(
//                                     text: productename[index],
//                                     fontSize: font12,
//                                   ),
//                                   Spacer(),
//                                   Text_Widget(
//                                     text: '${productAmount[index]} AED',
//                                     fontSize: font12,
//                                   )
//                                 ],
//                               )),
//                         );
//                       }),
//
//                   SizedBox(height: 35,)
//                 ],
//               ),
//             ),
//           );
//         }
//       ),
//     );
//   }
// }

///old code
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
//
//
// class SalesDetailsBottle extends StatelessWidget {
//   const SalesDetailsBottle({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<Salesmanhomescreencontroller>(context, listen: false);
//
//     List<String> productimage = [
//       'assets/hot&Cool Dispenser.png',
//       "assets/images/bottle rak.png",
//       "assets/miniwaterdispenser.png",
//       "assets/manual pump.png",
//       "assets/Tissue.png"
//     ];
//     List<String> petbottleimage = [
//       'assets/petBottles/b330ml.png',
//       "assets/petBottles/b500ml.png",
//       "assets/petBottles/b1.5l.png",
//     ];
//     List<String> bottlename = [
//       '350 Ml',
//       "500 Ml",
//       "1 L",
//     ];
//     List<String> productAmount = ["350", "20", "30", "15", "9"];
//     List<String> productename = [
//       "Hot & Cool Dispenser",
//       "Bottle Rak",
//       "Mini Water Dispenser",
//       "Manual Pump",
//       "Tissue 1*5 150 double ply"
//     ];
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       //
//       // appBar: AppBar(
//       //   title: const Text("Sales Details Bottle"),
//       //   backgroundColor: Colors.blue,
//       // ),
//       body: Stack(
//         children: [
//           sizedBoxHT15,
//         Container(
//         width: 500,
//         padding:
//         const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
//         decoration: BoxDecoration(
//           color: whiteF7F7,
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Pet Bottles',
//                       style: TextStyle(fontSize: 16, color: Colors.grey),
//                     ),
//                   ),
//                 ),
//                 ...List.generate(petbottleimage.length, (index) {
//                   return InkWell(
//                     onTap: () {
//                       switch (index) {
//                         case 0:
//                           homeProvider.select200ml();
//                           break;
//                         case 1:
//                           homeProvider.select300ml();
//                           break;
//                         case 2:
//                           homeProvider.select500ml();
//                           break;
//                       }
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                       width: width / 1.1,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         color: Colors.white,
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             height: height / 19,
//                             width: width / 8,
//                             margin: const EdgeInsets.only(right: 10),
//                             padding: const EdgeInsets.all(6),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(10),
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Colors.black12,
//                                   blurRadius: 1,
//                                   spreadRadius: 1,
//                                 ),
//                               ],
//                               color: Colors.white,
//                             ),
//                             child: Image.asset(petbottleimage[index]),
//                           ),
//                           Text('${bottlename[index]} x 24 Pcs', style: const TextStyle(fontSize: 14)),
//                           const Spacer(),
//                           const Text('10 AED', style: TextStyle(fontSize: 14))
//                         ],
//                       ),
//                     ),
//                   );
//                 }),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Accessories',
//                       style: TextStyle(fontSize: 16, color: Colors.grey),
//                     ),
//                   ),
//                 ),
//                 ListView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: productename.length,
//                   shrinkWrap: true,
//                   itemBuilder: (BuildContext context, int index) {
//                     return InkWell(
//                       onTap: () {
//                         if (productename[index] == "Hot & Cool Dispenser") {
//                           homeProvider.selectHotCoolDispenser();
//                           print("Clicked Hot & Cool Dispenser");
//                         } else if (productename[index] == "Bottle Rak") {
//                           homeProvider.selectBottleRak();
//                           print("ClickedBottle Rak");
//                         } else if (productename[index] == "Mini Water Dispenser") {
//                           homeProvider.selectMiniWaterDispenser();
//                         } else if (productename[index] == "Manual Pump") {
//                           homeProvider.selectManualPamp();
//                         } else if (productename[index] == "Tissue 1*5 150 double ply") {
//                           homeProvider.selectTissueDoublePly();
//                         }
//                       },
//
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//                         width: width / 1.1,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: Colors.white,
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                               height: height / 19,
//                               width: width / 8,
//                               margin: const EdgeInsets.only(right: 10),
//                               padding: const EdgeInsets.all(6),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 boxShadow: const [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 1,
//                                     spreadRadius: 1,
//                                   ),
//                                 ],
//                                 color: Colors.white,
//                               ),
//                               child: Image.asset(productimage[index]),
//                             ),
//                             Text(productename[index], style: const TextStyle(fontSize: 14)),
//                             const Spacer(),
//                             Text('${productAmount[index]} AED', style: const TextStyle(fontSize: 14))
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//           Positioned(
//               top: 0,
//               right: 0,
//               child: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(Icons.close)))
//         ],
//
//       ),
//     );
//   }
// }
//
// class ServiceAgreementSubscreen extends StatelessWidget {
//   const ServiceAgreementSubscreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Service Agreement"),
//       ),
//       body: const Center(
//         child: Text("Service Agreement Subscreen"),
//       ),
//     );
//   }
// }
