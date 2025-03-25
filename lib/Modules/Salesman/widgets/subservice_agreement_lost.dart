import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/TextFormField_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../controllers/serviceAgreementController.dart';

class SubserviceAgreementLost extends StatelessWidget {
  const SubserviceAgreementLost({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    bool? isChecked = false;
    return Consumer<ServiceAgreementProviderForSalesMan>(
        builder: (context1, value1, child) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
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
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Icon(
                                  CupertinoIcons.person,
                                  color: blue3F9D,
                                  size: 12,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residence Customer',
                                  fontSize: font10,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text_Widget(
                            text: 'Deposit 3',
                            fontSize: font12,
                            color: Colors.black,
                          ),
                        ),
                        sizedBoxWT8,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text_Widget(
                            text: 'Facility 2',
                            fontSize: font12,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: 'Lost Agreement',
                      fontSize: font15,
                      fontweight: wt500,
                      color: blue3F9D,
                    )
                  ],
                ),
                sizedBoxHT20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: width / 3.7,
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            "assets/petBottles/gallonbottle.png",
                            scale: 6,
                          ),
                          SizedBox(
                            width: width / 17.45,
                          ),
                          Text_Widget(
                            text: 'Lost',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: width / 3.4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: value1.decrementLostDeposit,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.minus,
                                color: blue3F9D,
                                size: 18,
                              ),
                            ),
                          ),
                          Text_Widget(
                            text: value1.lostDepositQuantity.toString(),
                            fontSize: font22,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: value1.incrementLostDeposit,
                            child: const CircleAvatar(
                              radius: 15,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.plus,
                                color: blue3F9D,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 12,
                ),
                // Align(
                //   alignment: Alignment.centerLeft,
                //   child: Consumer<ServiceAgreementController>(
                //     builder: (context1,controller,child) {
                //       return GestureDetector(
                //         onTap: () {
                //           controller.toggleCheckbox();
                //         },
                //         child: Row(
                //           mainAxisSize: MainAxisSize.min,
                //           children: [
                //             Container(
                //               width: 18,
                //               height: 18,
                //               decoration: BoxDecoration(
                //                 color: controller.isChecked ? Colors.red.shade500 : Colors.white,
                //                 border: controller.isChecked?Border.all(color: Colors.red):Border.all(color: Colors.grey),
                //                 borderRadius: BorderRadius.circular(3),
                //               ),
                //               child: controller.isChecked
                //                   ?  Icon(
                //                 Icons.check,
                //                 color: Colors.white,
                //                 size: 15,
                //               )
                //                   :  SizedBox.shrink(),
                //             ),
                //              SizedBox(width: 12),
                //             Text(
                //               'Bottle Damaged',
                //               style: TextStyle(
                //                 color:  Color(0xff545454),
                //                 fontSize: 12,
                //                 fontWeight: FontWeight.w500,
                //               ),
                //             ),
                //           ],
                //         ),
                //       );
                //     }
                //   ),
                // ),

                sizedBoxHT10,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Deposit Amount',
                      fontSize: font14,
                      fontweight: wt400,
                      color: Colors.black,
                    ),
                    Text_Widget(
                      text: '60 AED',
                      fontSize: font14,
                      fontweight: wt400,
                      color: Colors.black,
                    ),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Total Amount',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                        text: '40 AED',
                        fontSize: font14,
                        fontweight: wt600,
                        color: Colors.red),
                  ],
                ),
                sizedBoxHT10
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Hot & Cool Dispenser',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text_Widget(
                            text: 'Sale 0',
                            fontSize: font12,
                            color: Colors.black,
                          ),
                        ),
                        sizedBoxWT8,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text_Widget(
                            text: 'Facility 1',
                            fontSize: font12,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: width / 3.7,
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(
                            CupertinoIcons.tag,
                            size: 22,
                            color: black0000,
                          ),
                          SizedBox(
                            width: width / 17.45,
                          ),
                          Text_Widget(
                            text: 'Lost',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: width / 3.4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: value1.decrementLostSale,
                            child: const CircleAvatar(
                              radius: 15,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.minus,
                                color: blue3F9D,
                                size: 18,
                              ),
                            ),
                          ),
                          Text_Widget(
                            text: value1.lostSaleCount.toString(),
                            fontSize: font22,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: value1.incrementLostSale,
                            child: const CircleAvatar(
                              radius: 15,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.plus,
                                color: blue3F9D,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Total Price',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: '0 AED',
                      fontSize: font14,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                  ],
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                sizedBoxHT5,
                Row(
                  children: [
                    Text_Widget(
                      text: 'Summery',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Five Gallon Bottle',
                      fontSize: font14,
                    ),
                    Text_Widget(
                      text: '40 AED',
                      fontSize: font14,
                    ),
                  ],
                ),
                sizedBoxHT10,
                sizedBoxHT5,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                sizedBoxHT3,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Total Amount ',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: '40 AED',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                  ],
                ),
                sizedBoxHT5,
                TextFormField_Widget(
                  title: "Remarks",
                  titleColor: grey9B9B,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          sizedBoxHT45
        ],
      );
    });
  }
}
