import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/TextFormField_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../controllers/salesmanHomeScreenController.dart';
import '../controllers/serviceAgreementController.dart';

class SubserviceAgreementCancel extends StatelessWidget {
  const SubserviceAgreementCancel({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Consumer<ServiceAgreementController>(
      builder: (context1,value3,child) {
        return Consumer<SalesmenHomescreenController>(
          builder: (context,value,child) {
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
                                padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 1),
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
                            text: 'Cancel Agreement',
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
                      const Divider(
                        color: grey9B9B,
                        thickness: 0.45,
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Return Amount',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                              text: '60 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: blue3F9D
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
                            children:[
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
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/images/Frame 15914.png",scale: 4,),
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
                                  onTap: value.decrementReturn,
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
                                  text: value.returnCount.toString(),
                                  fontSize: font22,
                                  fontweight: wt500,
                                ),
                                InkWell(
                                  onTap: value.incrementReturn,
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
                            text: 'Return Amount' ,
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
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 0),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 7,),
                    decoration: BoxDecoration(
                      borderRadius: value3.isExpandedd? BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                      ):BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Lost", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                        IconButton(
                          icon: Icon(
                            value3.isExpandedd
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down_circle_outlined,
                          ),
                          onPressed: value3.toggleCancelContainerVisibility,
                        ),
                      ],
                    ),
                  ),
                ),
                if ( value3.isExpandedd)
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                       borderRadius: BorderRadius.only(
                         bottomLeft: Radius.circular(23),
                         bottomRight: Radius.circular(23),
                       )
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
                                    text: 'Lost Agreement',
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
                                      onTap: value.decrementLost,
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
                                      text: value.lostCount.toString(),
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    InkWell(
                                      onTap: value.incrementLost,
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
                                text: 'Amount' ,
                                fontSize: font13,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '-20 AED',
                                fontSize: font13,
                                fontweight: wt600,
                                color: Colors.red,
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
                                children:[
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
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(CupertinoIcons.tag,size: 24,),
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
                                      onTap: value3.decrementCancelSale,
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
                                      text: value3.cancelSaleCount.toString(),
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    InkWell(
                                      onTap: value3.incrementCancelSale,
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
                                text: 'Amount' ,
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
                  ],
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
                        color: Colors.grey,
                        height: 0.5,
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Facility Gallon Bottle (2)',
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
                            text: 'Deposit Gallon Bottle (2)',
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
                            text:"Hot & Cool Dispenser (1)",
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
                        children: [
                          Container(
                            height: 16,
                             width: width/5,
                            decoration: BoxDecoration(
                              color:redD0CA,
                              borderRadius: BorderRadius.circular(23)
                            ),
                            child: Center(child: Text_Widget(text: "Lost Items", fontSize: 9,color: Colors.red,)),
                          ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Gallon Bottle (1)',
                            fontSize: font14,
                          ),
                          Text_Widget(
                            text: '-20 AED',
                            fontSize: font14,
                            color: Colors.red ,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      const Divider(
                        color: grey9B9B,
                        thickness: 1,
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Return Amount ',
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
                sizedBoxHT20,
                Divider(
                  color: Colors.grey,
                  height: 0.5,
                ),
                SizedBox(height: 80,)
              ],
            );
          }
        );
      }
    );
  }
}
