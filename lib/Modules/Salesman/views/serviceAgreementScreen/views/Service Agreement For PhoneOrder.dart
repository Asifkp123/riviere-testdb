import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesmanHomeScreenController.dart';
import 'otp page For ServiceAgreement.dart';  // Import the provider

class ServiceAgreementForPhoneOrder extends StatelessWidget {
  const ServiceAgreementForPhoneOrder({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Service Agreement",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<SalesmenHomescreenController>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
                          Text_Widget(
                            text: 'Hot & Cool Dispenser',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Sale ${provider.orderQuantity}',
                                  fontSize: font12,
                                  color: Colors.black,
                                ),
                              ),
                              sizedBoxWT8,
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Facility 0',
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/facility.png", scale: 4),
                                Text_Widget(
                                  text: 'Facility',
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
                                  onTap: provider.removeOrder,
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
                                  text: provider.orderQuantity.toString(),
                                  fontSize: font22,
                                  fontweight: wt500,
                                ),
                                InkWell(
                                  onTap: provider.addOrder,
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
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Sale Radio Button
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              value: "Sale",
                              groupValue: provider.selectedType,
                              onChanged: (value) {
                                provider.selectType(value!);
                              },
                              activeColor: provider.selectedType == "Sale" ? Color(0xFF2C3F9D) : Colors.black,
                            ),
                          ),
                          Text_Widget(
                            text: 'Sale',
                            fontSize: font12,
                            color: Colors.black,
                            fontweight: wt600,
                          ),
                          sizedBoxWT10,

                          // Facility Radio Button
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              value: "Facility",
                              groupValue: provider.selectedType,
                              onChanged: (value) {
                                provider.selectType(value!);
                              },
                              activeColor: provider.selectedType == "Facility" ? Color(0xFF2C3F9D) : Colors.black,
                            ),
                          ),
                          Text_Widget(
                            text: 'Facility',
                            fontSize: font12,
                            color: Colors.black,
                            fontweight: wt600,
                          ),
                        ],
                      ),




                      const Divider(
                        color: grey9B9B,
                        thickness: 0.45,
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Prize',
                            fontSize: font13,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                            text: '${provider.totalAmount} AED',
                            fontSize: font13,
                            fontweight: wt600,
                            color:  Color(0xFF2C3F9D)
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
                            text: 'Summary',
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
                              text: "Hot & Cool Dispenser",
                              fontSize: font12,
                            color: Colors.black,
                              fontweight: wt400,

                            ),
                             Text_Widget(
                              text: ' 0 AED',
                               fontSize: font12,
                               color: Colors.black,
                               fontweight: wt400,
                             ),
                        ],
                      ),
                      sizedBoxHT5,
                      const Divider(
                        color: grey9B9B,
                        thickness: 0.45,
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Return Amount ',
                            fontSize: font12,
                            fontweight: wt600,
                          ),
                           Text_Widget(
                              text: '0 AED',
                              fontSize: font12,
                              fontweight: wt600,
                            ),

                        ],
                      ),
                    ],
                  )
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // Expanded(
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //      back(context);
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       elevation: 0,
                    //       foregroundColor: Color(0xFF2C3F9D), backgroundColor: Colors.white,
                    //       side: BorderSide(color: Color(0xFF2C3F9D), width: 0.44),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(24),
                    //       ),
                    //       padding:  EdgeInsets.symmetric(horizontal: 70, vertical: 14),
                    //     ),
                    //     child: Text(
                    //       'Cancel',
                    //       style: TextStyle(
                    //         color: Color(0xFF2C3F9D),
                    //         fontSize: font14,
                    //         fontWeight: FontWeight.w600,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // // Submit Button
                    // Expanded(
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //      callNext(OtpPageServiceAgreement(), context);
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       elevation: 0,
                    //       foregroundColor: Colors.white, backgroundColor: Color(0xFF2C3F9D),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(24),
                    //       ),
                    //       padding:  EdgeInsets.symmetric(horizontal: 70, vertical: 14),
                    //     ),
                    //     child: Text(
                    //       'Submit',
                    //       style: TextStyle(
                    //         color: Colors.white,
                    //         fontSize: font14,
                    //         fontWeight: FontWeight.w600,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                 Expanded(
                   child: SecondaryButton_Widget(text: "Cancel", onPressed: () {
                     back(context);
                   },
                   ),
                 ),
                    sizedBoxWT10,

                    Expanded(
                      child: PrimaryButton_Widget(text: "Submit", onPressed: () {
                        callNext(OtpPageServiceAgreement(), context);
                      },),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
