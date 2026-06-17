import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../models/EnquiryModel.dart';

class EnquiryHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  EnquiryModel items;
  EnquiryHomeContainer_Widget({super.key, this.onPressed, required this.items, });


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
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      //  constraints: BoxConstraints(maxWidth: width/1.8,),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: items.customerCategory == 'Residence Customer'
                                ? const ImageIcon(
                                    AssetImage('assets/icons/person.png'),
                                    color: blue3F9D,
                                    size: 13,
                                  )
                                : items.customerCategory == 'Corporate Customer'
                                    ? const ImageIcon(
                                        AssetImage('assets/icons/corporate.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      )
                                    : items.customerCategory == 'Shop'
                                        ? const ImageIcon(
                                            AssetImage('assets/icons/shop.png'),
                                            color: blue3F9D,
                                            size: 13,
                                          )
                                        : const ImageIcon(
                                            AssetImage('assets/icons/watchman.png'),
                                            color: blue3F9D,
                                            size: 13,
                                          ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                            child: Text_Widget(
                              text: items.customerCategory,
                              fontSize: font11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    items.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                    items.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                  ],
                ),
                items.dndStatus=="YES"?const Icon(
                  Icons.remove_circle,
                  size: 14,
                  color: red30000,
                ):const SizedBox.shrink(),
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
                    width: width/1.35,
                    child: Text_Widget(
                      text: items.buildingName,
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ),
                )
              ],
            ),
            CustomerCardWidget(
              items: items,
              showCustomerId: false,
            )
          ],
        ),
      ]),
    );
  }
}
