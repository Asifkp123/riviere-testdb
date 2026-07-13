import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/models/EnquiryModel.dart';
import '../../roomClipper.dart';

class HomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  EnquiryModel? items;
   HomeContainer_Widget({super.key, this.onPressed,this.items,});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 3),
                          child: Image.asset(
                            items!.customerCategory == "Normal Customer"
                                ? "assets/icons/user.png"
                                : items!.customerCategory == "Corporate Customer"
                                    ? "assets/icons/corporate_cust.png"
                                    : items!.customerCategory == "Watchman"
                                        ? "assets/icons/watchman_cust.png"
                                        : "assets/icons/shop_cust.png",

                            scale: 4, // Adjust scale as necessary
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                          child: Text_Widget(
                            text: items!.customerCategory,
                            fontSize: font11,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                  ),
                  items!.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                  items!.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                ],
              ),
               SizedBox(
                child: Row(
                  children: [
                    if ( items!.isNewCustomerEnquiry == "FALSE")
                      const Icon(
                        Icons.circle,
                        size: 13.5,
                        color: greenCF08,
                      ),
                    Icon(
                      Icons.remove_circle,
                      size: 14,
                      color: red30000,
                    ),
                    CircleAvatar(
                      backgroundColor: yellowD200,
                      radius: 6,
                      child: ImageIcon(
                        AssetImage('assets/icons/markVacation_Img.png'),
                        color: whiteFFFF,
                        size: 4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT8,
          Row(
            children: [
              const Icon(
                Icons.corporate_fare_outlined,
                color: black0000,
                size: 24,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: SizedBox(
                  width: width*0.4,
                  child: Text_Widget(
                    text: items!.buildingName,
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                ),
              ),
            ],
          ),
          sizedBoxHT15,
          CustomerCardWidget(items:items,),
        ],
      ),
    );
  }
}
