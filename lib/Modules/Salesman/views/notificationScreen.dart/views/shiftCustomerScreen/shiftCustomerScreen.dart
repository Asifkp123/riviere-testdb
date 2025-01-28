import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../controllers/salesmanHomeScreenController.dart';

class ShiftCustomerScreen extends StatelessWidget {
  const ShiftCustomerScreen({super.key});

  @override
  Widget build(BuildContext context) {


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesmenHomescreenController>(
      builder: (context1,value1,child) {
        return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: const Appbar_Widget(
              title: "Shift Customer",
              height: 66,
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Column(
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                                    padding:
                                    EdgeInsets.symmetric(horizontal: 9,vertical: 4),
                                    decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        const Padding(
                                          padding:
                                          EdgeInsets.symmetric(vertical: 3),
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
                                            fontSize: font11,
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
                                      text: 'Deposit 1',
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
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/Frame 15914.png",
                                      scale: 4,
                                    ),
                                    SizedBox(width: width/17.45,),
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
                                      text: value1.depositQuantityy.toString(),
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
                            thickness: 1,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Deposit Amount',
                                fontSize: font14,
                                fontweight: wt400,
                                color: blue3F9D,
                              ),
                              Text_Widget(
                                text: '20 AED',
                                fontSize: font14,
                                fontweight: wt400,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Divider(
                            color: Colors.grey,
                            height: 1,
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Facility Five Gallon Botttle (2)',
                                fontSize: font14,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text: '0 AED',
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
                                text: "Deposit Gallon Bottle (0)",
                                fontSize: font14,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          const Divider(
                            color: grey9B9B,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Return Amount',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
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
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                                    fontSize: width/25.68,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  // Container(
                                  //   padding: const EdgeInsets.symmetric(
                                  //       horizontal: 10, vertical: 6),
                                  //   decoration: BoxDecoration(
                                  //     color: greyF4F5,
                                  //     borderRadius: BorderRadius.circular(16),
                                  //   ),
                                  //   child: Text_Widget(
                                  //     text: 'Deposit 3',
                                  //     fontSize: font12,
                                  //     color: Colors.black,
                                  //   ),
                                  // ),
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
                                    Image.asset(
                                      "assets/images/Frame 15914.png",
                                      scale: 4,
                                    ),
                                    SizedBox(width: width/17.45,),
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
                                      onTap: value1.decrementSalee,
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
                                      text: value1.saleCountt.toString(),
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    InkWell(
                                      onTap: value1.incrementSalee,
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
                          Divider(
                            color: Colors.grey,
                            height: 1,
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Facility Hot & Cool Dispenser (1)',
                                fontSize: font14,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                                text: 'Facility Five Gallon Botttle (2)',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: ' Facility Hot & Cool Dispenser (1)',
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
                                text: 'Total Return Amount ',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT16,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: 'Cancel',
                            fontSize: font14,
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Submit',
                            fontSize: font14,
                            onPressed: () {
                              // Validate the form before sending request
                              // if (_formKey.currentState?.validate() ?? false) {
                              //   callNext(StoreOperators(), context);
                              // }
                            },
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ));
      }
    );
  }
}
