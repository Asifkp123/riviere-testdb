import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../controllers/serviceAgreementController.dart';

class SubserviceagreementReturn extends StatelessWidget {
  const SubserviceagreementReturn({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Consumer<ServiceAgreementController>(
      builder: (context1,value1,child) {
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
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal:4),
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
                                    padding:
                                    const EdgeInsets.only(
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
                              padding:  const EdgeInsets.symmetric(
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
                          text: 'Return Agreement',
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset("assets/images/Frame 15914.png",scale: 4,),
                              Text_Widget(
                                text: 'Return',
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
                                onTap: value1.decrementDeposit,
                                child:  CircleAvatar(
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
                                text: value1.depositQuantity.toString(),
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: value1.incrementDeposit,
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
                          text: 'Deposit Amount',
                          fontSize: font12,
                          fontweight: wt400,
                          color: blue3F9D,
                        ),
                        Text_Widget(
                          text: '60 AED',
                          fontSize: font12,
                          fontweight: wt400,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Divider(
                      color: grey9B9B,
                      thickness: 0.45,
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Facility Gallon Botttle (2)',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font12,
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
                          text: "Deposit Gallon Bottle (1)",
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '20 AED',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    const Divider(
                      color: grey9B9B,
                      thickness: 0.45,

                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Return Amount',
                          fontSize: font13,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '20 AED',
                          fontSize: font13,
                          fontweight: wt600,
                          color: Colors.black,
                        ),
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
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              padding:  const EdgeInsets.symmetric(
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
                          child:Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset("assets/images/Frame 15914.png",scale: 4,),
                              Text_Widget(
                                text: 'Return',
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
                                onTap: value1.decrementSale,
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
                                text: value1.saleCount.toString(),
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: value1.incrementSale,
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
                          text: 'Total Prize' ,
                          fontSize: font13,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font13,
                          fontweight: wt600,
                          color: Colors.black,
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
                          text: 'Facility Gallon Botttle (2)',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font12,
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
                          text: "Deposit Gallon Bottle (1)",
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '20 AED',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                      ],
                    ),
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
                          text: 'Total Return Amount ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(

                          text: '20 AED',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT45
            ],
        );
      }
    );
  }
}
