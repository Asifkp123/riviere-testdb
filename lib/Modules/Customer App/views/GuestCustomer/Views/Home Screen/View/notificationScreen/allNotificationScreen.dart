import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Payment/PaymentPageGuestApp.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../../Constants/fontWeights.dart';


class AllNotificationScreen extends StatelessWidget {
   AllNotificationScreen({super.key});

  final List<String>Price=['420 AED','365 AED','160 AED'];
   final List<String>OfferName=['Buy 60 Five Gallon Bottle','Buy 56 Bottle 365 AED','Buy 28 Five Gallon Bottle'];
   final List<String>AddOns=['10 FIVE GALLON + COOLER FREE','8 FIVE GALLON + DISPENSER FREE','5 GALLON + MANUAL PUMB FREE'];


  
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Container(
        padding:  EdgeInsets.all(16 ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(text: 'Special Offer Just for You!', fontSize: font14,fontweight: wt600,),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(71)
                  ),
                  child:Text_Widget(text: 'Offers', fontSize: font12,fontweight: wt500,color: blue3F9D,),
                )
              ],
            ),
            Text_Widget(text: 'Enjoy exclusive savings! Take advantage of our limited-time offer and receive additional benefits on your next order. Don’t miss out on these special rates – act now and make the most of this opportunity!',
              fontSize: font14,fontweight: wt400,textAlign: TextAlign.start,),
            sizedBoxHT10,
            // ListView.builder(
            //   itemBuilder: (context, index) {
            //
            // },)
            SizedBox(
             height: 250,
              child: ListView.builder(
                itemCount: Price.length,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                child: Image.asset(
                                  'assets/gif/offer-ezgif.com-crop.gif',

                                  scale: 12,
                                ),
                              ),
                              sizedBoxWT32,

                              SizedBox(
                                child: Text_Widget(
                                  text: Price[index], // Correctly access `price` using `index`
                                  fontSize: 16,
                                  fontweight: wt600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                         Container(
                          color: whiteF3F3,
                          width:180,
                          height: 1,
                         ),
                          SizedBox(height: 10),
                          Text_Widget(
                            text: OfferName[index], // Access `offerName` using `index`
                            fontSize: 14,
                            fontweight: wt500,
                          ),
                          sizedBoxHT8,
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                            decoration: BoxDecoration(
                                color: red1AD64700,
                                borderRadius: BorderRadius.circular(71)
                            ),
                            child:Text_Widget(text: 'Add-Ons', fontSize: font12,color: red04700,),
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: AddOns[index], // Access `addOns` using `index`
                            fontSize: 12,
                            color: black0000,
                          ),
                          sizedBoxHT12,
                          PrimaryButton_Widget(text: 'Buy Now', onPressed: (){
                            callNext(PaymentpageGuestApp(), context);
                          })
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),






          ],
        ),

    );
  }
}
