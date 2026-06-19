import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/roomClipper.dart';

import '../../../../Sales Executive/models/EnquiryModel.dart';

class SalesmanOrderCard extends StatelessWidget {
  EnquiryModel? enquiry;
   SalesmanOrderCard({super.key,this.enquiry});

  @override
  Widget build(BuildContext context) {
    final customerData = enquiry??EnquiryModel.dummy();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      // height: height / 3.6,
      width: width / 1.08,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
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
                    //  constraints: BoxConstraints(maxWidth: width/1.8,),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: customerData.customerCategory == "Residence Customer"
                                ? const Icon(
                                    CupertinoIcons.person,
                                    color: Colors
                                        .blue, // Replace with your blue3F9D color
                                    size: 13,
                                  )
                                : customerData.customerCategory == "Corporate Customer"
                                    ? Image.asset(
                                        "assets/icons/corporate.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : customerData.customerCategory == "Shop"
                                        ? Image.asset(
                                            "assets/icons/shop.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )
                                        : Image.asset(
                                            "assets/icons/watchman.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )),
                        Padding(
                          padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                          child: Text_Widget(
                            text: customerData.customerCategory,
                            fontSize: font11,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                  ),
                  enquiry?.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                  enquiry?.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox()
                ],
              ),
                const Spacer(),
              if (customerData.isNewCustomerEnquiry == "FALSE")
                const Icon(
                  Icons.circle,
                  size: 13.5,
                  color: greenCF08,
                ),
                customerData.dndStatus=="YES"?
                const Row(
                 children: [
                   Icon(
                    Icons.remove_circle,
                    size: 15,
                    color: red30000,
                                     ),
                 ],
               ):SizedBox(),
               customerData.orderStatus == "CANCEL"
                   ? const Row(
                       children: [
                         Icon(
                           Icons.cancel,
                           size: 15,
                           color: Colors.red,
                         ),
                         SizedBox(width: 4),
                         Text("CANCELLED",
                             style: TextStyle(
                                 color: Colors.red,
                                 fontSize: 10,
                                 fontWeight: FontWeight.bold)),
                       ],
                     )
                   : const SizedBox(),
              // const SizedBox(width: 8),
              // Visibility(
              //   visible:
              //   child: const Stack(
              //     children: [
              //       SizedBox(
              //         width: 30,
              //         child: Icon(
              //           Icons.circle,
              //           size: 14,
              //           color: greenCF08,
              //         ),
              //       ),
              //       Positioned(
              //         right: 0,
              //         child: Icon(
              //           Icons.remove_circle,
              //           size: 14,
              //           color: red30000,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
                        text: customerData.buildingName,
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidget(items: enquiry,)
        ],
      ),
    );
  }
}
