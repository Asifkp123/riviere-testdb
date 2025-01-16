

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/smallBottleSubscribed/widget/smallBottleGridView_Widget.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';

import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';


class SmallBottleScreenSubscribedCA extends StatelessWidget {
  const SmallBottleScreenSubscribedCA({super.key});




  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: whiteF9F9,
            title:Text_Widget(text: 'Small Bottles', fontSize: font18,fontweight: wt500,) ,
            centerTitle: true,
            leading: IconButton(onPressed: (){
              back(context);
            }, icon: Icon(CupertinoIcons.back,size: 20,),),
          ),
          body:
          Container(
            color: whiteFFFF,
            child:
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 265,
                      width: width,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage('assets/images/smallBottleCover4x.png'),fit: BoxFit.fill),
                         borderRadius: BorderRadius.circular(16.67)
                      ),
                      child:
                      Align(
                        alignment: Alignment(0.6,0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(text: 'RIVIERE', fontSize: font39,fontweight: wt800,color: whiteFFFF,),
                            RichText(
                              text: TextSpan(
                              text: '1.5',
                              style: GoogleFonts.poppins(textStyle: TextStyle(
                                fontWeight: wt800,
                                fontSize: font31,
                                color: whiteFFFF
                              )),
                                children: [
                                  TextSpan(
                                    text: 'Ltr',
                                    style: GoogleFonts.poppins(textStyle: TextStyle(
                                        fontWeight: wt800,
                                        fontSize: font17,
                                        color: whiteFFFF
                                    )),),
                                  TextSpan(
                                    text: ' X ',
                                    style: GoogleFonts.poppins(textStyle: TextStyle(
                                        fontWeight: wt800,
                                        fontSize: font31,
                                        color: whiteFFFF
                                    )),
      
                                  ),
                                  TextSpan(
                                    text: '12',
                                    style: GoogleFonts.poppins(textStyle: TextStyle(
                                        fontWeight: wt800,
                                        fontSize: font31,
                                        color: whiteFFFF
                                    )),
      
                                  ),
                                  TextSpan(
                                    text: 'Psc',
                                    style: GoogleFonts.poppins(textStyle: TextStyle(
                                        fontWeight: wt800,
                                        fontSize: font17,
                                        color: whiteFFFF
                                    )),
                                  )
                                ]),
                            ),
      
                            RichText(
                                text: TextSpan(
                                  text: '6.5 AED ',
                                  style: GoogleFonts.poppins(textStyle: TextStyle(
                                    fontWeight: wt700,
                                      fontSize: font16,
                                      color: black0000,
                                  )),
                                  children: [
                                    TextSpan(
                                      text: '7 AED  ',
                                      style: GoogleFonts.poppins(textStyle: TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                          fontWeight: wt600,
                                          fontSize: font11,
                                          color: grey5555,
                                      )),
                                    ),
      
                                TextSpan(
                                  text: '10% ',
                                  style: GoogleFonts.poppins(textStyle: TextStyle(
                                      fontWeight: wt700,
                                      fontSize: font11,
                                      color: yellowFF00,
                                  )),
                                ),
                            TextSpan(
                              text: 'off',
                              style: GoogleFonts.poppins(textStyle: TextStyle(
                                  fontWeight: wt700,
                                  fontSize: font11,
                                  color: yellowFF00
                              )),
                            )
                                  ]
                                )),
                            sizedBoxHT45,
                            PrimaryButton_Widget(text: 'Order Now',
                                fontweight: wt700,
                                fontSize: font14,
                                textColor: yellowFF00,
                                onPressed: (){
                                callNext(PaymentPageSubApp(), context);
                                }),
      
                          ],
                        ),
                      ),
                    ),
                    sizedBoxHT22,
      
                    SmallBottleViewSubscribedWidget(context),
      
      
                  ],
                ),
              ),
            ),
          )
      
      ),
    );
  }
}
