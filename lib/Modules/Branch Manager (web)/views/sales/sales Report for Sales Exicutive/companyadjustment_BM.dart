import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/views/sales/sales Report for Sales Exicutive/Widget/Container Widgets.dart';

class CompanyadjustmentBm extends StatelessWidget {
  const CompanyadjustmentBm({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              Container(
                height: 60,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray
                                      .withOpacity(0.34)),
                              shape: BoxShape.circle),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    Text_Widget(
                      text: "Company Adjustment",
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              sizedBoxHT15,
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container_Widget_For_SalesReport(
                        backgroundColor: Color(0xffACFF95),
                        title: 'Company Adjustment',
                        paymentData: '- 85 AED',
                        countData: '10',
                        textColor: Color(0xff2BC500),
                      ),
                      sizedBoxHT15,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: 6,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return  Container(
                              margin: EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.all(width / 160),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width:180,
                                    padding: EdgeInsets.symmetric(horizontal: width/240,vertical: height/236),
                                    decoration: BoxDecoration(
                                        color: blueF3FF,
                                        borderRadius: BorderRadius.circular(width / 106.66),
                                        border: Border.all(color: whiteEBEB)),

                                    child:Row(
                                      children: [
                                        Icon(CupertinoIcons.person,color: blue3F9D,size: 12),
                                        SizedBox(width: width/192,),
                                        Text_Widget(text: 'Residence Costumer', fontSize: 10,color: blue3F9D)
                                      ],
                                    ) ,
                                  ),
                                  SizedBox(height: height/94,),
                                  Row(
                                    children: [
                                      Image(image: AssetImage(
                                          'assets/icons/person2_Icon.png'),
                                        width:12,),
                                      SizedBox(width: width / 192,),
                                      Text_Widget(text: 'Muhammed Irfan',
                                        fontSize: 16,
                                        fontweight: wt500,)
                                    ],
                                  ),
                                  SizedBox(height: height / 75,),
                                  Row(
                                    children: [
                                      Icon(Icons.corporate_fare_outlined,
                                        color: black0000, size: 12,),
                                      SizedBox(width: width / 192,),
                                      Text_Widget(text: 'Shadiya Buliding - 101 A',
                                        fontSize: 16,
                                        fontweight: wt500,),
                                    ],
                                  ),
                                  SizedBox(height: height / 75,),

                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.phone_outlined, color: black0000,
                                            size: 12,),
                                          SizedBox(width: width / 192,),
                                          Text_Widget(text: '055 748 3347',
                                            fontSize: 16,
                                            fontweight: wt500,),
                                        ],
                                      ),
                                      Text_Widget(text: '100 AED',
                                        fontSize: 16,
                                        color: black1111,
                                        fontweight: wt600,)

                                    ],
                                  ),


                                  SizedBox(height: height / 95,),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              child: Row(
                                                children: [
                                                  Image(image: AssetImage(
                                                      'assets/web/icons/idIcon.png'),
                                                    width:12,),
                                                  SizedBox(width: width / 192,),
                                                  Text_Widget(text: 'ID987654',
                                                    fontSize: 16,
                                                    fontweight: wt500,)
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: width / 60,),

                                            SizedBox(
                                              child: Row(
                                                children: [
                                                  Image(image: AssetImage(
                                                      'assets/icons/img.png'
                                                  ),
                                                    width:12,),
                                                  SizedBox(width: width / 192,),
                                                  Text_Widget(text: '6.5 AED',
                                                    fontSize: 16,
                                                    fontweight: wt500,),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),


                                      //SizedBox(width: width / 80,),
                                      Expanded(
                                        child: SizedBox(
                                          child:
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Text_Widget(text: 'Card',
                                                fontSize: 16,
                                                fontweight: wt400,
                                                color: black1111,
                                              )

                                            ],
                                          ),
                                        ),
                                      )

                                    ],
                                  ),
                                  SizedBox(height: height / 75,),
                                  Row(
                                    children: [
                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Image(image: AssetImage(
                                                'assets/icons/bottleOutlined.png'),
                                              width: 10,),
                                            SizedBox(width: width / 192,),
                                            Text_Widget(text: '2',
                                              fontSize: 14,
                                              fontweight: wt500,)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: width / 80,),
                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Icon(CupertinoIcons.square_stack_3d_up,
                                              color: black0000,
                                              size: 12,),
                                            SizedBox(width: width / 192,),
                                            Text_Widget(text: '5',
                                              fontSize: 14,
                                              fontweight: wt500,)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: width / 80,),
                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.bed_outlined, color: black0000,
                                              size: 12,),
                                            SizedBox(width: width / 192,),
                                            Text_Widget(text: '306',
                                              fontSize: 14,
                                              fontweight: wt500,)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: width / 80,),

                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Image(image: AssetImage(
                                                'assets/icons/location.png'),
                                              width:12,),
                                            SizedBox(width: width / 192,),
                                            Text_Widget(text: 'Ajman',
                                              fontSize: 14,
                                              fontweight: wt500,)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: width / 80,),

                                      SizedBox(
                                        child: Row(
                                          children: [
                                            Image(image: AssetImage(
                                                'assets/icons/route-03New.png'),
                                              color: black0000,
                                              width: 12,),
                                            SizedBox(width: width / 192,),
                                            Text_Widget(text: '2',
                                              fontSize: 14,
                                              fontweight: wt500,)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: width / 80,),
                                      Spacer(),
                                      Text_Widget(text: '05-07-2024    12:40 PM',
                                        fontSize: 14,
                                        color: black1111,
                                        fontweight: wt400,)

                                    ],
                                  ),
                                ],
                              ),

                            );
                          },
                        ),
                      )






                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
