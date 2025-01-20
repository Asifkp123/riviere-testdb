import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'package:flutter/material.dart';

class InhandProductsForExecutive extends StatelessWidget {
  const InhandProductsForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Names List
    List<String> names = [
      "Five Gallon Bottle",
      "Mini Water Dispenser",
      "Hot & Cool Dispenser",
      "Manual Pump",
      "Bottle Rak",
    ];

    // Images List
    List<String> images = [
      "assets/Bottle.png",
      "assets/icons/miniwaterdispenser.png",
      "assets/hot&Cool Dispenser.png",
      "assets/manual pump.png",
      "assets/bottleRak.png",
    ];

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'In Hand Products',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: names.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Stack(
                children: [

                  Container(
                    padding: const EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      // color: Colors.yellow,
                      borderRadius: BorderRadius.circular(15),

                    ),
                    child: Container(
                      height: height / 5.5,
                      width: width,
                      decoration: BoxDecoration(
                        color: whiteFAFA,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 15),
                        child: Row(
                          children: [
                            // Image Avatar
                            Container(
                              height: height / 12,
                              width: height / 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color:Color(0xffD7D7D7)),
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 35,
                                child: Image.asset(
                                  images[index],
                                  fit: BoxFit.contain,
                                  scale: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Details Section
                            Expanded(
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Header Row
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Expanded(child: SizedBox()),
                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Issued",
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Return",
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Net",fontSize: 10,
                                                  color:grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                      Expanded(
                                        child: Align(alignment: Alignment.center,
                                          child: Text_Widget(text: "Total",fontSize: 10,
                                                  color: grey5454,
                                                  fontweight: FontWeight.w400)),
                                        ),

                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // Deposit Row
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child:  Text_Widget(text:"Deposit",
                                                fontSize: 12,
                                                color: grey5454,
                                                fontweight: FontWeight.w400)),

                                      ...List.generate(3, (i) {
                                        return Expanded(
                                          child: Container(margin: EdgeInsets.symmetric(horizontal: 3),
                                           // width: width / 10,
                                            height: 25,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:  whiteEBEB),
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5)
                                            ),
                                            child: Center(
                                              child: Text_Widget(text:
                                                i == 2 ? "5" : "0",
                                                    fontSize: 12,
                                                    color: black1111,
                                                    fontweight: FontWeight.w400),
                                              ),
                                            ),

                                        );
                                      }),
                                      Expanded(
                                        child: Text_Widget(text: "32.5",
                                            textAlign: TextAlign.center,
                                                fontSize: 17,
                                                color: blue3F9D,
                                                fontweight: FontWeight.w600)),
                                    ],
                                  ),
                                   SizedBox(height: 8),
                                  // Sale Row
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child:  Text_Widget(text: "Sale",
                                                fontSize: 12,
                                                color: grey5454,
                                                fontweight: FontWeight.w400)),

                                      ...List.generate(3, (i) {
                                        return Expanded(
                                          child: Container(margin: EdgeInsets.symmetric(horizontal: 3),
                                            width: width / 10,
                                            height: 25,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color:  whiteEBEB),
                                              borderRadius: BorderRadius.circular(5),
                                              color: whiteFFFF,
                                            ),
                                            child:  Center(
                                              child: Text_Widget(text:
                                                "0",
                                                    fontSize: 12,
                                                    color: black1111,
                                                    fontweight: FontWeight.w400),
                                              ),
                                            ),

                                        );
                                      }),
                                      Expanded(
                                        child:  Text_Widget(text: "AED",
                                            textAlign: TextAlign.center,
                                                fontSize: 17,
                                                color: blue3F9D,
                                                fontweight: FontWeight.w600)),

                                    ],
                                  ),
                                ],
                              ),
                            ),
                             SizedBox(width: 8),
                            // Total Section
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                SizedBox(height: 5),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Name Label
                  Positioned(
                    left: 10,
                    top: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(2),
                        child: Container(
                          padding:  EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color:  blueF3FF,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text_Widget(text:
                            names[index],
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111),
                          ),
                        ),
                      ),
                    ),


                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ------------------------gpt code---------------------------
// class InhandProductsForExecutive extends StatelessWidget {
//   const InhandProductsForExecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     // Names List
//     List<String> names = [
//       "Five Gallon Bottle",
//       "Mini Water Dispenser",
//       "Hot & Cool Dispenser",
//       "Manual Pump",
//       "Bottle Rak",
//     ];
//
//     // Images List
//     List<String> images = [
//       "assets/Bottle.png",
//       "assets/icons/miniwaterdispenser.png",
//       "assets/hot&Cool Dispenser.png",
//       "assets/manual pump.png",
//       "assets/bottleRak.png",
//     ];
//
//     // Total Amount List
//     List<String> totals = ["32.5 AED", "30 AED", "000 AED", "000 AED", "000 AED"];
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text('In Hand Products'),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: ListView.builder(
//           physics: const BouncingScrollPhysics(),
//           itemCount: names.length,
//           itemBuilder: (BuildContext context, int index) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 15),
//               child: Stack(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.only(top: 25),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.3),
//                           spreadRadius: 2,
//                           blurRadius: 5,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Container(
//                       height: height / 5.5,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 15, vertical: 10),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             CircleAvatar(
//                               backgroundColor: Colors.white,
//                               radius: 35,
//                               child: Image.asset(
//                                 images[index],
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                             const SizedBox(width: 15),
//                             Expanded(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       _buildHeader("Issued"),
//                                       _buildHeader("Return"),
//                                       _buildHeader("Net"),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 10),
//                                   _buildRowItem("Deposit", ["5", "0", "5"], width),
//                                   const SizedBox(height: 10),
//                                   _buildRowItem("Sale", ["0", "0", "0"], width),
//                                 ],
//                               ),
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const Text(
//                                   "Total",
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 5),
//                                 Text(
//                                   totals[index],
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.blue,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     left: width / 12,
//                     top: 0,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.blue[50],
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 15, vertical: 5),
//                         child: Text(
//                           names[index],
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader(String text) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 12,
//         color: Colors.grey,
//         fontWeight: FontWeight.w400,
//       ),
//     );
//   }
//
//   Widget _buildRowItem(String title, List<String> values, double width) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 12,
//             color: Colors.grey,
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//         ...values.map((value) {
//           return Container(
//             width: width / 12,
//             height: 30,
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey[300]!),
//               color: Colors.white,
//             ),
//             child: Center(
//               child: Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ],
//     );
//   }
// }

// ---------------------------------------2nd----------------------------------
// class InhandProductsForExecutive extends StatelessWidget {
//   const InhandProductsForExecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     // Names List
//     List<String> names = [
//       "Five Gallon Bottle",
//       "Mini Water Dispenser",
//       "Hot & Cool Dispenser",
//       "Manual Pump",
//       "Bottle Rak",
//     ];
//
//     // Images List
//     List<String> images = [
//       "assets/Bottle.png",
//       "assets/icons/miniwaterdispenser.png",
//       "assets/hot&Cool Dispenser.png",
//       "assets/manual pump.png",
//       "assets/bottleRak.png",
//     ];
//
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: 'In Hand Products',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Column(
//           children: [
//             sizedBoxHT15,
//             Expanded(
//               child: ListView.builder(
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: names.length,
//                 itemBuilder: (BuildContext context, int index) {
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Stack(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.only(top: 20),
//                           color: whiteF4F4,
//                           child: Container(
//                             height: height / 7,
//                             width: width,
//                             decoration: BoxDecoration(
//                               color: whiteFAFA,
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 5, vertical: 15),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     height: height / 2,
//                                     width: width / 8,
//                                     decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         border: Border.all(color: greyF4F4)),
//                                     child: CircleAvatar(
//                                       backgroundColor: whiteFFFF,
//                                       radius: 35,
//                                       child: Image.asset(
//                                         images[index],
//                                         scale: 5,
//                                       ),
//                                     ),
//                                   ),
//                                   sizedBoxWT8,
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text_Widget(
//                                               text: "Issued",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             Text_Widget(
//                                               text: "Return",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             Text_Widget(
//                                               text: "Net",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                           ],
//                                         ),
//                                         sizedBoxHT8,
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text_Widget(
//                                               text: "Deposit",
//                                               fontSize: font12,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             ...List.generate(3, (i) {
//                                               return Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: greyF4F4),
//                                                   color: whiteFFFF,
//                                                 ),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: i == 2 ? "5" : "0",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               );
//                                             }),
//                                           ],
//                                         ),
//                                         sizedBoxHT8,
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text_Widget(
//                                               text: "Sale",
//                                               fontSize: font12,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             ...List.generate(3, (i) {
//                                               return Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: greyF4F4),
//                                                   color: whiteFFFF,
//                                                 ),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: i == 1 ? "0" : "0",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               );
//                                             }),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   sizedBoxWT8,
//                                   Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Text_Widget(
//                                         text: "Total",
//                                         fontSize: font10,
//                                         color: grey5454,
//                                         fontweight: wt400,
//                                       ),
//                                       const SizedBox(height: 5),
//                                       Text_Widget(
//                                         text: "32.5\nAED",
//                                         fontSize: font15,
//                                         color: blue3F9D,
//                                         fontweight: wt600,
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           left: width / 12,
//                           top: height / 355,
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: whiteFFFF,
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(2),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 15, vertical: 8),
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(15),
//                                 ),
//                                 child: Center(
//                                   child: Text_Widget(
//                                     text: names[index],
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: black1111,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// -------------------------------------1st-------------------------------------
// class InhandProductsForExecutive extends StatelessWidget {
//   const InhandProductsForExecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     // Names List
//     List<String> names = [
//       "Five Gallon Bottle",
//       "Mini Water Dispenser",
//       "Hot & Cool Dispenser",
//       "Manual Pump",
//       "Rak",
//       "Others"
//     ];
//
//     // Images List
//     List<String> images = [
//       "assets/Bottle.png",
//       "assets/icons/miniwaterdispenser.png",
//       "assets/hot&Cool Dispenser.png",
//       "assets/manual pump.png",
//       "assets/bottleRak.png",
//       "assets/bottleRak.png",
//
//     ];
//
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: 'In Hand Products',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Column(
//           children: [
//             sizedBoxHT15,
//             Expanded(
//               child: ListView.builder(
//                 physics: const BouncingScrollPhysics(),
//                 itemCount: names.length,
//                 itemBuilder: (BuildContext context, int index) {
//
//
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Stack(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.only(top: 20),
//                           color: whiteF4F4,
//                           child: Container(
//                             // margin: const EdgeInsets.symmetric(horizontal: 15),
//                             height: height / 7,
//                             width: width,
//                             decoration: BoxDecoration(
//                               color: whiteFAFA,
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 5, vertical: 15),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     height:height/2,
//                                     width:width/8,
//                                     decoration: BoxDecoration(
//
//                                       shape: BoxShape.circle,
//
//                                       border: Border.all(color: greyF4F4)
//                                     ),
//                                     child: CircleAvatar(
//                                       backgroundColor: whiteFFFF,
//                                       radius: 35,
//                                       child: Image.asset(
//                                         images[index],
//                                         scale: 5,
//                                       ),
//                                     ),
//                                   ),
//                                   // const SizedBox(width: 10),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.center,
//                                       children: [
//                                         Row(
//                                           mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text_Widget(
//                                               text: "Issued",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             Text_Widget(
//                                               text: "Return",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             Text_Widget(
//                                               text: "Net",
//                                               fontSize: font10,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                           ],
//                                         ),
//                                         sizedBoxHT8,
//                                         Row(
//                                           mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text_Widget(
//                                               text: "Deposit",
//                                               fontSize: font12,
//                                               color: grey5454,
//                                               fontweight: wt400,
//                                             ),
//                                             ...List.generate(3, (i) {
//                                               return Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(color: greyF4F4),
//                                                     color: whiteFFFF,
//                                                 ),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: i == 2 ? "5" : "0",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               );
//                                             }),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   sizedBoxWT8,
//                                   Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Text_Widget(
//                                         text: "Total",
//                                         fontSize: font10,
//                                         color: grey5454,
//                                         fontweight: wt400,
//                                       ),
//                                       const SizedBox(height: 5),
//                                       Text_Widget(
//                                         text: "32.5\nAED",
//                                         fontSize: font15,
//                                         color: blue3F9D,
//                                         fontweight: wt600,
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           left: width / 12,
//                           top: height / 355,
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: whiteFFFF,
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(2),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 15, vertical: 8),
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(15),
//                                 ),
//                                 child: Center(
//                                   child: Text_Widget(
//                                     text: names[index],
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: black1111,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// -----------------------------------------------------OLD DESIGN------------------------------------------------------------
// class InhandProductsForExecutive extends StatelessWidget {
//   const InhandProductsForExecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height=MediaQuery.of(context).size.height;
//     var width=MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: 'In Hand Products',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Column(
//           children: [
//
//             sizedBoxHT15,
//             ListView.builder(
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: 6,
//               shrinkWrap: true,
//               itemBuilder: (BuildContext context, int index) {
//
//                 // Names List
//                 List<String> names = [
//                   "Five Gallon Bottle",
//                   "Mini Water Dispenser",
//                   "Hot & Cool Dispenser ",
//                   "Manual Pump",
//                   "Rak",
//                   "Others"
//                 ];
//
//                 // Images List
//                 List<String> images = [
//                   "assets/Bottle.png",
//                   "assets/icons/miniwaterdispenser.png",
//                   "assets/hot&Cool Dispenser.png",
//                   "assets/manual pump.png",
//                   "assets/bottleRak.png",
//                   ""
//                 ];
//
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Stack(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.only(top: 20),
//                         child: Container(
//                           margin: EdgeInsets.symmetric(horizontal: 15),
//                           height: height / 7,
//                           width: width / 1,
//                           decoration: BoxDecoration(
//                               color: whiteF4F4,
//                               borderRadius: BorderRadius.circular(15)),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 15, vertical: 15),
//                             child: Row(
//                               mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 15),
//                                   child: CircleAvatar(
//                                     backgroundColor: whiteFFFF,
//                                     radius: 35,
//                                     child: Image.asset(
//                                       images[index],
//                                       scale: 4,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(top: 12),
//                                   child: Column(
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                         children: [
//
//                                           Row(
//                                             children: [
//                                               sizedBoxWT58,
//                                               Text_Widget(
//                                                 text: "Issued",
//                                                 fontSize: font10,
//                                                 color: grey5454,
//                                                 fontweight: wt400,
//                                               ),
//                                               sizedBoxWT10,
//                                               Text_Widget(
//                                                 text: "Return",
//                                                 fontSize: font10,
//                                                 color: grey5454,
//                                                 fontweight: wt400,
//                                               ),
//                                               sizedBoxWT10,
//                                               Text_Widget(
//                                                 text: "Net",
//                                                 fontSize: font10,
//                                                 color: grey5454,
//                                                 fontweight: wt400,
//                                               )
//                                             ],
//                                           ),
//                                           sizedBoxHT8,
//                                           Row(
//                                             children: [
//                                               Text_Widget(
//                                                 text: "Deposit",
//                                                 fontSize: font12,
//                                                 color: grey5454,
//                                                 fontweight: wt400,
//                                               ),
//                                               sizedBoxWT10,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "5",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               ),
//                                               sizedBoxWT8,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "0",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               ),
//                                               sizedBoxWT8,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "5",
//                                                     fontSize: font12,
//                                                     color: grey5454,
//                                                     fontweight: wt500,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                           sizedBoxHT8,
//                                           Row(
//                                             children: [
//                                               Text_Widget(
//                                                 text: "Facility",
//                                                 fontSize: font12,
//                                                 color: grey5454,
//                                                 fontweight: wt400,
//                                               ),
//                                               sizedBoxWT14,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "5",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               ),
//                                               sizedBoxWT8,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "0",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               ),
//                                               sizedBoxWT8,
//                                               Container(
//                                                 width: width / 12,
//                                                 decoration: BoxDecoration(
//                                                     color: whiteFFFF),
//                                                 child: Center(
//                                                   child: Text_Widget(
//                                                     text: "5",
//                                                     fontSize: font12,
//                                                     color: black0000,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(top: 12),
//                                   child: Column(
//                                     children: [
//
//                                       Text_Widget(
//                                         text: "Total",
//                                         fontSize: font10,
//                                         color: grey5454,
//                                         fontweight: wt400,
//                                       ),
//                                       sizedBoxHT5,
//                                       Text_Widget(
//                                         text: "32.5\nAED",
//                                         fontSize: font15,
//                                         color: blue3F9D,
//                                         fontweight: wt600,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//
//                               ],
//                             ),
//
//                           ),
//                         ),
//                       ),
//
//                       Positioned(
//                         left: width / 12,
//                         top: height/355,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
//                           // height: height / 30,
//                           // width: width / 2.5,
//                           decoration: BoxDecoration(
//                               color: blueF3FF,
//                               borderRadius: BorderRadius.circular(15)),
//                           child: Center(
//                             child: Text_Widget(
//                               text: names[index],
//                               fontSize: font14,
//                               fontweight: wt500,
//                               color: black1111,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
// }
///
// import 'package:flutter/material.dart';
//
// import '../../Constants/SizedBox.dart';
// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../Widgets/textWidget/texts_Widget.dart';
//
// class InhandProductsForExecutive extends StatelessWidget {
//   const InhandProductsForExecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(
//         title: 'In Hand Products',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//               decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: whiteEBEB)
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     height: 37,
//                     width: 37,
//                     decoration: BoxDecoration(
//                       color: whiteFFFF,
//                       borderRadius: BorderRadius.circular(9),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Color.fromARGB(255, 155, 150, 150),
//                           spreadRadius: 0.05,
//                           offset: Offset(.05, 0.05),
//                         ),
//                       ],
//                     ),
//                     child: Center(
//                       child: Image.asset("assets/Bottle.png",fit: BoxFit.contain,),
//                     ),
//                   ),
//                   sizedBoxWT5,
//                   Text_Widget(text: 'Five Gallon Bottle', fontSize: font14,fontweight: wt400,color: black1111,),
//                   const Spacer(),
//                   Text_Widget(text: '10', fontSize: font14,fontweight: wt600,color: black1111,)
//                 ],
//               ),
//             ),
//             sizedBoxHT10,
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//               decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: whiteEBEB)
//               ),
//               child:Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text_Widget(text: 'Accessories', fontSize: font14,fontweight: wt500,color: grey5454,),
//                   sizedBoxHT10,
//                   ListView.builder(
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: 5,
//                     itemBuilder:(context, index) {
//                       List<Map<String, String>> accessoriesCards = [
//                         {
//                           'text': "Hot & Coll Dispenser",
//                           'iconName': 'assets/hot&Cool Dispenser.png',
//                           'count': '2',
//                         },
//                         {
//                           'text': "Bottle Rak",
//                           'iconName': "assets/images/bottle rak.png",
//                           'count': '1',
//                         },
//                         {
//                           'text': "Mini Water Dispenser",
//                           'iconName': "assets/miniwaterdispenser.png",
//                           'count': '1',
//                         },
//                         {
//                           'text': "Manual Pump",
//                           'iconName': "assets/manual pump.png",
//                           'count': '1',
//                         },
//                         {
//                           'text': "Tissue 1x5 150 Doubly ply",
//                           'iconName': "assets/Tissue.png",
//                           'count': '4',
//                         },
//                       ];
//                       final cardData = accessoriesCards[index];
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 20),
//                         child: Row(
//                           children: [
//                             Container(
//                               height: 37,
//                               width: 37,
//                               decoration: BoxDecoration(
//                                 color: whiteFFFF,
//                                 borderRadius: BorderRadius.circular(9),
//                                 boxShadow: const [
//                                   BoxShadow(
//                                     color: Color.fromARGB(255, 155, 150, 150),
//                                     spreadRadius: 0.05,
//                                     offset: Offset(.05, 0.05),
//                                   ),
//                                 ],
//                               ),
//                               child: Center(
//                                 child: Image.asset(cardData['iconName']!,fit: BoxFit.contain,scale: 4,),
//                               ),
//                             ),
//                             sizedBoxWT5,
//                             Text_Widget(text: cardData['text']!, fontSize: font14,fontweight: wt400,color: black1111,),
//                             const Spacer(),
//                             Text_Widget(text: cardData['count']!, fontSize: font14,fontweight: wt600,color: black1111,)
//                           ],
//                         ),
//                       );
//
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
