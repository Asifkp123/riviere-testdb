import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class SubserviceAgreementLost extends StatefulWidget {
  const SubserviceAgreementLost({super.key});

  @override
  State<SubserviceAgreementLost> createState() => _SubserviceAgreementLostState();
}

class _SubserviceAgreementLostState extends State<SubserviceAgreementLost> {
  int saleCount=0;
  int depositQuantity = 0;
  int facilityQuantity = 0;
  void incrementFacility() {
    setState(() {
      facilityQuantity++;
    });
  }

  void decrementFacility() {
    if (facilityQuantity > 0) {
      setState(() {
        facilityQuantity--;
      });
    }
  }

  void incrementSale() {
    setState(() {
      saleCount++;
    });
  }

  void decrementSale() {
    if (saleCount > 0) {
      setState(() {
        saleCount--;
      });
    }
  }
  void incrementDeposit() {
    setState(() {
      depositQuantity++;
    });
  }

  void decrementDeposit() {
    if (depositQuantity > 0) {
      setState(() {
        depositQuantity--;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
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
                        padding: const EdgeInsets.symmetric(horizontal: 4),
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/images/water_bottle.png",scale: 4,),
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
                          onTap: decrementDeposit,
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
                          text: '$depositQuantity',
                          fontSize: font22,
                          fontweight: wt500,
                        ),
                        InkWell(
                          onTap: incrementDeposit,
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
                thickness: 1,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Deposit Amount',
                    fontSize: font12,
                    fontweight: wt400,
                    color: Colors.black,
                  ),
                  Text_Widget(
                    text: '60 AED',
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
                    text: 'Total Amount',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: '40 AED',
                    fontSize: font14,
                    fontweight: wt600,
                    color: Colors.red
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
                        text: 'Water Dispenser',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  Row(
                    children:[
                      Container(
                        padding:  const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: greyF4F5,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text_Widget(
                          text: 'Deposit 0',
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
                        const Icon(
                          CupertinoIcons.tag,
                          size: 22,
                          color: black0000,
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
                          onTap: decrementSale,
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
                          text: '$saleCount',
                          fontSize: font22,
                          fontweight: wt500,
                        ),
                        InkWell(
                          onTap: incrementSale,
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
                thickness: 1,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Water Dispenser',
                    fontSize: font14,
                  ),
                  Text_Widget(
                    text: '0 AED',
                    fontSize: font14,
                  ),
                ],
              ),
              sizedBoxHT5,
              const Divider(
                color: grey9B9B,
                thickness: 1,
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
            ],
          ),
        ),
        sizedBoxHT45
      ],
    );
  }
}
