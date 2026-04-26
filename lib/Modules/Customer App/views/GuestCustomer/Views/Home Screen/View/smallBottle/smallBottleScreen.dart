

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/smallBottle/widget/smallBottleGridView_Widget.dart';

import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../Login Screen/registrationScreen.dart';
import '../../../../../SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';
import '../../../Payment/PaymentPageGuestApp.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SmallBottleScreen extends StatelessWidget {
  const SmallBottleScreen({super.key});




  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Colors.white,
        body:
        SafeArea(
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
                  'Small Bottles',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: wt500,
                    fontSize: 18,
                  ),
                ),
                backgroundColor: Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    color: whiteFFFF,
                    child:
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            // Container(
                            //   height: 265,
                            //   width: width,
                            //   decoration: BoxDecoration(
                            //     image: DecorationImage(image: AssetImage('assets/images/smallBottleCover4x.png'),fit: BoxFit.fill),
                            //      borderRadius: BorderRadius.circular(16.67)
                            //   ),
                            //   child:
                            //   Align(
                            //     alignment: Alignment(0.6,0),
                            //     child: Column(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         Text_Widget(text: 'RIVIERE', fontSize: font39,fontweight: wt800,color: whiteFFFF,),
                            //         RichText(
                            //           text: TextSpan(
                            //           text: '1.5',
                            //           style: GoogleFonts.poppins(textStyle: TextStyle(
                            //             fontWeight: wt800,
                            //             fontSize: font31,
                            //             color: whiteFFFF
                            //           )),
                            //             children: [
                            //               TextSpan(
                            //                 text: 'Ltr',
                            //                 style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                     fontWeight: wt800,
                            //                     fontSize: font17,
                            //                     color: whiteFFFF
                            //                 )),),
                            //               TextSpan(
                            //                 text: ' X ',
                            //                 style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                     fontWeight: wt800,
                            //                     fontSize: font31,
                            //                     color: whiteFFFF
                            //                 )),
                            //
                            //               ),
                            //               TextSpan(
                            //                 text: '12',
                            //                 style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                     fontWeight: wt800,
                            //                     fontSize: font31,
                            //                     color: whiteFFFF
                            //                 )),
                            //
                            //               ),
                            //               TextSpan(
                            //                 text: 'Psc',
                            //                 style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                     fontWeight: wt800,
                            //                     fontSize: font17,
                            //                     color: whiteFFFF
                            //                 )),
                            //               )
                            //             ]),
                            //         ),
                            //
                            //         RichText(
                            //             text: TextSpan(
                            //               text: '6.5 AED ',
                            //               style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                 fontWeight: wt700,
                            //                   fontSize: font16,
                            //                   color: black0000,
                            //               )),
                            //               children: [
                            //                 TextSpan(
                            //                   text: '7 AED  ',
                            //                   style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                     decoration: TextDecoration.lineThrough,
                            //                       fontWeight: wt600,
                            //                       fontSize: font11,
                            //                       color: grey5555,
                            //                   )),
                            //                 ),
                            //
                            //             TextSpan(
                            //               text: '10% ',
                            //               style: GoogleFonts.poppins(textStyle: TextStyle(
                            //                   fontWeight: wt700,
                            //                   fontSize: font11,
                            //                   color: yellowFF00,
                            //               )),
                            //             ),
                            //         TextSpan(
                            //           text: 'off',
                            //           style: GoogleFonts.poppins(textStyle: TextStyle(
                            //               fontWeight: wt700,
                            //               fontSize: font11,
                            //               color: yellowFF00
                            //           )),
                            //         )
                            //               ]
                            //             )),
                            //         sizedBoxHT45,
                            //         Consumer<CustomerProvider>(
                            //             builder: (context,custPro,_) {
                            //             return PrimaryButton_Widget(text: 'Order Now',
                            //                 fontweight: wt700,
                            //                 fontSize: font14,
                            //                 textColor: yellowFF00,
                            //                 onPressed: () async {
                            //                   SharedPreferences prefs = await SharedPreferences.getInstance();
                            //                   String? custId =  prefs.getString("customerId");
                            //                   if (custId == null || custId.isEmpty) {
                            //                     custPro.getAllRegions();
                            //                     callNext(RegistrationscreenForCA(), context);
                            //                   }
                            //                   else{
                            //                     callNext(PaymentPageSubApp(), context);
                            //                   }
                            //                 }
                            //             );
                            //           }
                            //         ),
                            //
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            // sizedBoxHT22,
                  
                            SmallBottleViewWidget(context),
                  
                            // Container(
                            //   height: height,
                            //   child: GridView.builder(
                            //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisSpacing: 16,crossAxisSpacing: 16,mainAxisExtent: 252),
                            //       itemCount: 8,
                            //     physics: NeverScrollableScrollPhysics(),
                            //     shrinkWrap: true,
                            //     itemBuilder:(context, index) {
                            //       return Container(
                            //         width: width,
                            //         padding: EdgeInsets.symmetric(horizontal: 15),
                            //         decoration: BoxDecoration(
                            //             borderRadius: BorderRadius.circular(20),
                            //             color: whiteFFFF,
                            //             boxShadow: [
                            //               BoxShadow(
                            //                   color: whiteF3F3,
                            //                   blurRadius: 4,
                            //                   spreadRadius: 1,
                            //                   offset: Offset(0,0)
                            //               )
                            //             ]
                            //         ),
                            //         child:
                            //         Column(
                            //           children: [
                            //             sizedBoxHT8,
                            //             Container(
                            //               width:width ,height: 120,
                            //              decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/1_5ltr[1].png'),fit: BoxFit.contain)),
                            //               child: Padding(
                            //                 padding: const EdgeInsets.all(35),
                            //                 child: Align(
                            //                   alignment: Alignment.topRight,
                            //                   child: Container(
                            //                       padding: EdgeInsets.all(6),
                            //                       decoration: BoxDecoration(
                            //                           shape: BoxShape.circle,
                            //                           color: whiteFFFF,
                            //                           boxShadow: [
                            //                             BoxShadow(
                            //                                 color: whiteF3F3,
                            //                                 blurRadius: 4,
                            //                                 spreadRadius: 1,
                            //                                 offset: Offset(0,0)
                            //                             )
                            //                           ]),
                            //                       child:SvgPicture.asset('assets/icons/shopping_cart.svg',)
                            //                   ),
                            //                 ),
                            //               ),
                            //             ),
                            //             sizedBoxHT10,
                            //             Text_Widget(text: 'Riviere 1.5 Ltr x 12 Psc', fontSize: font14,),
                            //             sizedBoxHT5,
                            //             Row(
                            //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //               children: [
                            //                 SizedBox(child: Row(
                            //                   children: [
                            //                     Text_Widget(text: '10 AED', fontSize: font14,fontweight: wt500,),
                            //                     sizedBoxWT3,
                            //                     Text(
                            //                       '11 AED',
                            //                       style: GoogleFonts.poppins(textStyle: TextStyle(color: grey9B9B,fontSize: 10,
                            //                           decoration: TextDecoration.lineThrough)),
                            //                     )
                            //                   ],
                            //                 )),
                            //                 SizedBox(child: Row(
                            //                   children: [
                            //                     Text_Widget(text: '25% ', fontSize: font14,color:greenC759 ,),
                            //                     Text_Widget(text: 'off', fontSize: font14,color:greenC759 ,),
                            //                   ],
                            //                 )),
                            //               ],
                            //             ),
                            //             sizedBoxHT8,
                            //
                            //             ElevatedButton(
                            //               onPressed: () {
                            //
                            //               },
                            //               style: ElevatedButton.styleFrom(
                            //                 foregroundColor: Colors.black, backgroundColor: Colors.white,
                            //                 side: BorderSide(color: whiteF3F3, width: 1),
                            //                 elevation: 0,
                            //                 shape: RoundedRectangleBorder(
                            //                   borderRadius: BorderRadius.circular(100),
                            //                 ),
                            //               ),
                            //               child: Padding(
                            //                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            //                 child: Text_Widget(text: 'Buy Now',fontSize: font12,fontweight: wt600, color: blue3F9D,),
                            //               ),
                            //             )
                            //
                            //
                            //           ],
                            //         )
                            //         ,
                            //
                            //       );
                            //     } ,
                            //
                            //
                            //   ),
                            // )
                  
                  
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )

    );
  }
}
