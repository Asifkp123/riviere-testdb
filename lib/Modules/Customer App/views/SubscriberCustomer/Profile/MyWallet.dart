import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'AddMoneytowalletScreen.dart';
class MyWallet extends StatelessWidget {
  const MyWallet({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'My Wallet',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),

              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
              
                  children: [
                    sizedBoxHT25,
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: LinearGradient(
                              colors: [
                                blue5BCC,
                                blue9CFE, // blue9CFE
                                blue5BCC, // blue5BCC
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          // height: height/8,
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: SizedBox(
                            width: width * 1,
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5,left: 16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
              
                                      RichText(
                                        text: TextSpan(
                                          text: '890',
                                          style: TextStyle(
                                            fontSize: 61,
                                            color: whiteFFFF,
                                            fontWeight: wt700,
                                          ),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: 'AED ',
                                              style: TextStyle(
                                                fontSize: 32,
                                                color: whiteFFFF,
                                                fontWeight: wt700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
              
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Text_Widget(
                                          text: "Available Balance",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                      sizedBoxHT15,
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                            right: width/10,
                            top: width/18,
                            child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
                        Positioned(
                          right: width/15,
                          bottom: width/15,
                          child: const Stack(
                            children: [
                              SizedBox(
                                width: 70,
                                child: Icon(
                                  Icons.circle,
                                  size: 23,
                                  color: blue7BD7,
                                ),
                              ),
                              Positioned(
                                right: 12,
                                child: Icon(
                                  Icons.circle,
                                  size: 23,
                                  color: blueCEF3,
                                ),
                              ),
                            ],
                          ),
                        ),
              
                      ],
                    ),
                    sizedBoxHT15,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(right: 162),
                            child:
                              Text_Widget(text: "Transaction History", fontSize: font16,fontweight: FontWeight.w500,color: black1111,),
              
                          ),
                          sizedBoxHT13,
                          ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: 6,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                // Names List
                                List<String> names = [
                                  "Added to Wallet",
                                  "Purchased 2 Five Gallon Bottles",
                                  "Added to Wallet",
                                  "Purchased 2 Five Gallon Bottles",
                                  "Added to Wallet",
                                  "Purchased 2 Five Gallon Bottles",
                                ];
              
                                // value List
                                List<String> value = [
                                  "+400",
                                  "13",
                                  "+100",
                                  "13",
                                  "+80",
                                  "13",
                                ];
              
                                return Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 15),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: Colors.grey.shade200,
                                                radius: 15,
                                                child: Icon(
                                                  Icons.arrow_forward,
                                                  color: index % 2 == 0 ? greenC759 : red3B30,
                                                  size: 17,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(text: names[index], fontSize: font13,fontweight: wt400,color: black1111,),
                                                  Text_Widget(text: "16-11-2024", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                                                ],
                                              )
                                            ],
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              style: TextStyle(
                                                fontSize: font12,
                                                fontWeight: wt400,
                                                color: black1111,
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: value[index],
                                                  style: TextStyle(
                                                    fontWeight: wt700,
                                                    fontSize: font16,
                                                    color: black1111,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: " AED",
                                                  style: TextStyle(
                                                    fontWeight: wt700,
                                                    fontSize: font10,
                                                    color: black1111,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Divider(color: greyDEDEDE,),
                                    sizedBoxHT10,
                                  ],
                                );
                              }
              
                          ),
                          // Padding(
                          //   padding: EdgeInsets.only(top: 2),
                          //   child: Container(
                          //       width: width/1,
                          //       height: height/18,
                          //       child: PrimaryButton_Widget(text: "+ Add Money to Wallet", onPressed: (){},)),
                          // ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
        bottomNavigationBar: Container(
          width: double.infinity,
          height: height/12,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            // color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: PrimaryButton_Widget(
            text: "+  Add Money to Wallet",
            onPressed: () {
              callNext(AddMoneytowalletScreen(), context);
            },
          ),
        )

    );
  }
}
// class MyWallet extends StatelessWidget {
//   const MyWallet({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       appBar: Appbar_Widget(
//         title: "My Wallet",
//         fontSize: 16,
//         fontWeight: wt500,
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//
//           children: [
//             sizedBoxHT25,
//             Stack(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     gradient: LinearGradient(
//                       colors: [
//                         blue5BCC,
//                         blue9CFE, // blue9CFE
//                         blue5BCC, // blue5BCC
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                   ),
//                   // height: height/8,
//                   margin: EdgeInsets.symmetric(horizontal: 15),
//                   child: SizedBox(
//                     width: width * 1,
//                     child: Stack(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(top: 5,left: 16),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//
//                               RichText(
//                                 text: TextSpan(
//                                   text: '890',
//                                   style: TextStyle(
//                                     fontSize: 61,
//                                     color: whiteFFFF,
//                                     fontWeight: wt700,
//                                   ),
//                                   children: <TextSpan>[
//                                     TextSpan(
//                                       text: 'AED ',
//                                       style: TextStyle(
//                                         fontSize: 32,
//                                         color: whiteFFFF,
//                                         fontWeight: wt700,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//
//                               Padding(
//                                 padding: const EdgeInsets.only(left: 8.0),
//                                 child: Text_Widget(
//                                   text: "Available Balance",
//                                   fontSize: font10,
//                                   fontweight: wt400,
//                                   color: whiteFFFF,
//                                 ),
//                               ),
//                               sizedBoxHT15,
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                     right: width/10,
//                     top: width/18,
//                     child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
//                 Positioned(
//                   right: width/15,
//                   bottom: width/15,
//                   child: const Stack(
//                     children: [
//                       SizedBox(
//                         width: 70,
//                         child: Icon(
//                           Icons.circle,
//                           size: 23,
//                           color: blue7BD7,
//                         ),
//                       ),
//                       Positioned(
//                         right: 12,
//                         child: Icon(
//                           Icons.circle,
//                           size: 23,
//                           color: blueCEF3,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//               ],
//             ),
//             sizedBoxHT15,
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(right: 162),
//                     child:
//                       Text_Widget(text: "Transaction History", fontSize: font16,fontweight: FontWeight.w500,color: black1111,),
//
//                   ),
//                   sizedBoxHT13,
//                   ListView.builder(
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: 6,
//                       shrinkWrap: true,
//                       itemBuilder: (BuildContext context, int index) {
//                         // Names List
//                         List<String> names = [
//                           "Added to Wallet",
//                           "Purchased 2 Five Gallon Bottles",
//                           "Added to Wallet",
//                           "Purchased 2 Five Gallon Bottles",
//                           "Added to Wallet",
//                           "Purchased 2 Five Gallon Bottles",
//                         ];
//
//                         // value List
//                         List<String> value = [
//                           "+400",
//                           "13",
//                           "+100",
//                           "13",
//                           "+80",
//                           "13",
//                         ];
//
//                         return Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.symmetric(horizontal: 15),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CircleAvatar(
//                                         backgroundColor: Colors.grey.shade200,
//                                         radius: 15,
//                                         child: Icon(
//                                           Icons.arrow_forward,
//                                           color: index % 2 == 0 ? greenC759 : red3B30,
//                                           size: 17,
//                                         ),
//                                       ),
//                                       sizedBoxWT10,
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text_Widget(text: names[index], fontSize: font13,fontweight: wt400,color: black1111,),
//                                           Text_Widget(text: "16-11-2024", fontSize: font10,fontweight: wt400,color: grey9B9B,),
//                                         ],
//                                       )
//                                     ],
//                                   ),
//                                   RichText(
//                                     text: TextSpan(
//                                       style: TextStyle(
//                                         fontSize: font12,
//                                         fontWeight: wt400,
//                                         color: black1111,
//                                       ),
//                                       children: [
//                                         TextSpan(
//                                           text: value[index],
//                                           style: TextStyle(
//                                             fontWeight: wt700,
//                                             fontSize: font16,
//                                             color: black1111,
//                                           ),
//                                         ),
//                                         TextSpan(
//                                           text: " AED",
//                                           style: TextStyle(
//                                             fontWeight: wt700,
//                                             fontSize: font10,
//                                             color: black1111,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             ),
//                             sizedBoxHT10,
//                             Divider(color: greyDEDEDE,),
//                             sizedBoxHT10,
//                           ],
//                         );
//                       }
//
//                   ),
//                   // Padding(
//                   //   padding: EdgeInsets.only(top: 2),
//                   //   child: Container(
//                   //       width: width/1,
//                   //       height: height/18,
//                   //       child: PrimaryButton_Widget(text: "+ Add Money to Wallet", onPressed: (){},)),
//                   // ),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//         bottomNavigationBar: Container(
//           width: double.infinity,
//           height: height/12,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           decoration: BoxDecoration(
//             // color: Colors.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 10,
//                 offset: const Offset(0, -4),
//               ),
//             ],
//           ),
//           child: PrimaryButton_Widget(
//             text: "+  Add Money to Wallet",
//             onPressed: () {
//               callNext(AddMoneytowalletScreen(), context);
//             },
//           ),
//         )
//
//     );
//   }
// }
