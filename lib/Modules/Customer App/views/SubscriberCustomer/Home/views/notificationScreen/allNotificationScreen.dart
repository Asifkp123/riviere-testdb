import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/fontWeights.dart';


class AllNotificationScreenSubscribe_CA extends StatelessWidget {
   AllNotificationScreenSubscribe_CA({super.key});


  final List<String>price=['420 AED','365 AED','160 AED'];
  final List<String>offerName=['Buy 60 Five Gallon Bottle','Buy 56 Bottle 365 AED','Buy 28 Five Gallon Bottle'];
  final List<String>addOns=['10 FIVE GALLON + COOLER FREE','8 FIVE GALLON + DISPENSER FREE','5 GALLON + MANUAL PUMB FREE'];

   final List<String>notificationTitle=['Emergency Repairs','Special Offer Just for You!','System Upgrades'];
   final List<String>notificationType=['Information','Offers','Information'];
   final List<String>notificationContend=['Power outages affecting water systems','Enjoy exclusive savings! Take advantage of our limited-time offer and receive additional benefits on your next order. Don’t miss out on these special rates – act now and make the most of this opportunity!','Enhancing our network with newer technology and expanded capacity.'];
   final List<String>dateAndTime=['06-07-2024  04:37 PM','06-07-2024  04:37 PM','06-07-2024  04:34 PM'];





   @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return   ListView.builder(
        shrinkWrap: true,
        itemCount:notificationTitle.length ,
        itemBuilder: (context, index) {
        return   Padding(
          padding: const EdgeInsets.symmetric(vertical:5),
          child: Container(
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
                    Text_Widget(text: notificationTitle[index], fontSize: font14,fontweight: wt600,),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(71)
                      ),
                      child:Text_Widget(text:notificationType[index], fontSize: font12,fontweight: wt500,color: blue3F9D,),
                    )
                  ],
                ),
                sizedBoxHT5,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(text: notificationContend[index],
                    fontSize: font14,textAlign: TextAlign.left,),
                ),
                sizedBoxHT10,
                notificationType[index]=='Offers'?
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      itemCount: price.length,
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
                                SizedBox(
                                  child: Row(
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
                                          text: price[index], // Correctly access `price` using `index`
                                          fontSize: 16,
                                          fontweight: wt600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                Container(
                                  color: whiteF3F3,
                                  width:180,
                                  height: 1,
                                ),
                                SizedBox(height: 10),
                                Text_Widget(
                                  text: offerName[index], // Access `offerName` using `index`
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
                                  text: addOns[index], // Access `addOns` using `index`
                                  fontSize: 12,
                                  color: black0000,
                                ),
                                sizedBoxHT12,
                                PrimaryButton_Widget(text: 'Buy Now', onPressed: (){
                                  callNext(PaymentPageSubApp(), context);
                                })
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
              :
                  SizedBox.shrink(),
                sizedBoxHT4,

                Align(
                    alignment: Alignment.bottomRight,
                    child: Text_Widget(text: dateAndTime[index],fontSize: font12,color: grey9B9B,)),





              ],
            ),
          ),
        );
      },
    );
  }
}

